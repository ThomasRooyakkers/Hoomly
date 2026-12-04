import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/nest_database.dart';
import '../server/server_store.dart';
import 'session_cache.dart';

part 'kept_changes.g.dart';

/// Changes that were still waiting to be sent when a sign-in ended by itself
/// (refresh token expired or revoked, NEST-57).
///
/// A deliberate sign-out removes them with everything else. A sign-in that
/// ends by itself keeps them, together with the id of the user they belong
/// to, and clears the rest of the cache. When that user signs in again they
/// are sent as usual; when someone else signs in they are discarded, so
/// nothing passes between users of the same phone. The owner includes the
/// chosen server, so changes kept while switching servers never reach the
/// new one.
class KeptChanges {
  KeptChanges(this._db);

  final NestDatabase _db;

  /// Clears the cache after a sign-in ended by itself, keeping the queued
  /// changes for the user it belonged to (from the cached profile). Without
  /// a known user the changes go too. Safe to call more than once: an owner
  /// recorded earlier is kept.
  Future<void> keepAndForget() async {
    final userId = (await SessionCache(_db).readUser())?.id;
    final owner =
        await _db.readValue(keptChangesOwnerKey) ??
        (userId == null ? null : await _ownerFor(userId));
    if (owner != null && await _db.countPendingOps() > 0) {
      await _db.writeValue(keptChangesOwnerKey, owner);
      await _db.clearAll(keepPendingOps: true);
    } else {
      await _db.clearAll();
    }
  }

  /// Called once [userId] has signed in, before anything is sent: keeps the
  /// kept changes for the same user (they are then sent by each feature's
  /// queue) and removes them for anyone else.
  Future<void> settle(int userId) async {
    final owner = await _db.readValue(keptChangesOwnerKey);
    if (owner == null) return;
    if (owner != await _ownerFor(userId)) await _db.deleteAllPendingOps();
    await _db.writeValue(keptChangesOwnerKey, null);
  }

  /// The user on the chosen server.
  Future<String> _ownerFor(int userId) async =>
      '${await _db.readValue(chosenServerKey) ?? ''}#$userId';

  /// Number of kept changes waiting for their user to sign in again.
  Stream<int> watchCount() => _db
      .watchValue(keptChangesOwnerKey)
      .asyncMap((owner) async => owner == null ? 0 : _db.countPendingOps());
}

@Riverpod(keepAlive: true)
KeptChanges keptChanges(Ref ref) =>
    KeptChanges(ref.watch(nestDatabaseProvider));

/// Kept changes waiting for their user to sign in again; the sign-in screen
/// mentions them.
@riverpod
Stream<int> keptChangesCount(Ref ref) =>
    ref.watch(keptChangesProvider).watchCount();
