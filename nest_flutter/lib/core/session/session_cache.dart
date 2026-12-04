import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:nest_client/nest_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/settings/data/profile_repository.dart';
import '../database/nest_database.dart';
import '../household/household_repository.dart';

part 'session_cache.g.dart';

/// Whether [error] means the server could not be reached (as opposed to the
/// server refusing the request). Only these fall back to the cached profile.
/// Besides network errors this counts the gateway errors a proxy or
/// Cloudflare Tunnel returns while the server itself is down (502–504,
/// Cloudflare's 520–530).
bool isNetworkError(Object error) => switch (error) {
  ServerpodClientNetworkException() ||
  SocketException() ||
  TimeoutException() => true,
  ServerpodClientHttpException(:final statusCode) =>
    (statusCode >= 502 && statusCode <= 504) ||
        (statusCode >= 520 && statusCode <= 530),
  _ => false,
};

/// The signed-in user's profile and households, kept in the local database
/// so the app can start without a connection (NEST-56). Removed with the
/// rest of the cache on sign-out ([NestDatabase.clearAll]).
class SessionCache {
  SessionCache(this._db);

  final NestDatabase _db;

  static const profileKey = 'session.profile';
  static const householdsKey = 'session.households';

  Future<NestUser?> readUser() async {
    final json = await _readJson(profileKey);
    return json is Map<String, dynamic> ? NestUser.fromJson(json) : null;
  }

  Future<void> writeUser(NestUser user) =>
      _db.writeValue(profileKey, jsonEncode(user.toJson()));

  Future<List<MyHousehold>?> readHouseholds() async {
    final json = await _readJson(householdsKey);
    if (json is! List) return null;
    return [
      for (final h in json) MyHousehold.fromJson(h as Map<String, dynamic>),
    ];
  }

  Future<void> writeHouseholds(List<MyHousehold> households) => _db.writeValue(
    householdsKey,
    jsonEncode([for (final h in households) h.toJson()]),
  );

  Future<Object?> _readJson(String key) async {
    final raw = await _db.readValue(key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw);
    } on FormatException {
      // Written by another version of the app: treat as no cache.
      return null;
    }
  }
}

@Riverpod(keepAlive: true)
SessionCache sessionCache(Ref ref) =>
    SessionCache(ref.watch(nestDatabaseProvider));

/// Whether the app currently shows the cached profile or households because
/// the server cannot be reached. While it does, the app tries again in the
/// background with a growing delay (5–60 s) until the server answers.
@Riverpod(keepAlive: true)
class SessionOffline extends _$SessionOffline {
  static const _firstRetryDelay = Duration(seconds: 5);
  static const _maxRetryDelay = Duration(seconds: 60);

  final _stale = <String>{};
  Timer? _retry;
  var _delay = _firstRetryDelay;

  @override
  bool build() {
    ref.onDispose(() => _retry?.cancel());
    return false;
  }

  /// Records that [source] (`profile` or `households`) was served from the
  /// cache, or loaded fresh again.
  void markCached(String source, {required bool cached}) {
    if (cached) {
      _stale.add(source);
    } else {
      _stale.remove(source);
    }
    state = _stale.isNotEmpty;
    if (_stale.isEmpty) {
      _retry?.cancel();
      _retry = null;
      _delay = _firstRetryDelay;
    } else if (_retry == null) {
      _scheduleRetry();
    }
  }

  void _scheduleRetry() {
    _retry = Timer(_delay, () {
      _retry = null;
      final next = _delay * 2;
      _delay = next > _maxRetryDelay ? _maxRetryDelay : next;
      if (_stale.contains('profile')) ref.invalidate(currentUserProvider);
      if (_stale.contains('households')) ref.invalidate(myHouseholdsProvider);
      // If the retry fails again it is served from the cache once more and
      // calls markCached, which schedules the next try.
    });
  }
}
