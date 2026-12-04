// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_cache.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sessionCache)
final sessionCacheProvider = SessionCacheProvider._();

final class SessionCacheProvider
    extends $FunctionalProvider<SessionCache, SessionCache, SessionCache>
    with $Provider<SessionCache> {
  SessionCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionCacheHash();

  @$internal
  @override
  $ProviderElement<SessionCache> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SessionCache create(Ref ref) {
    return sessionCache(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionCache value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionCache>(value),
    );
  }
}

String _$sessionCacheHash() => r'c97abba4d11108e95b024c3c37b11d37ebee817d';

/// Whether the app currently shows the cached profile or households because
/// the server cannot be reached. While it does, the app tries again in the
/// background with a growing delay (5–60 s) until the server answers.

@ProviderFor(SessionOffline)
final sessionOfflineProvider = SessionOfflineProvider._();

/// Whether the app currently shows the cached profile or households because
/// the server cannot be reached. While it does, the app tries again in the
/// background with a growing delay (5–60 s) until the server answers.
final class SessionOfflineProvider
    extends $NotifierProvider<SessionOffline, bool> {
  /// Whether the app currently shows the cached profile or households because
  /// the server cannot be reached. While it does, the app tries again in the
  /// background with a growing delay (5–60 s) until the server answers.
  SessionOfflineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionOfflineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionOfflineHash();

  @$internal
  @override
  SessionOffline create() => SessionOffline();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$sessionOfflineHash() => r'c2fe0533781121f90274b9159afc08b1050e48e0';

/// Whether the app currently shows the cached profile or households because
/// the server cannot be reached. While it does, the app tries again in the
/// background with a growing delay (5–60 s) until the server answers.

abstract class _$SessionOffline extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
