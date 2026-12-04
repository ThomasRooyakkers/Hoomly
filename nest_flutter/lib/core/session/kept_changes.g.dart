// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kept_changes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(keptChanges)
final keptChangesProvider = KeptChangesProvider._();

final class KeptChangesProvider
    extends $FunctionalProvider<KeptChanges, KeptChanges, KeptChanges>
    with $Provider<KeptChanges> {
  KeptChangesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keptChangesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keptChangesHash();

  @$internal
  @override
  $ProviderElement<KeptChanges> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KeptChanges create(Ref ref) {
    return keptChanges(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeptChanges value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeptChanges>(value),
    );
  }
}

String _$keptChangesHash() => r'8b0fafb097652495c3304aaf3d8f0b75bfc74a9c';

/// Kept changes waiting for their user to sign in again; the sign-in screen
/// mentions them.

@ProviderFor(keptChangesCount)
final keptChangesCountProvider = KeptChangesCountProvider._();

/// Kept changes waiting for their user to sign in again; the sign-in screen
/// mentions them.

final class KeptChangesCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// Kept changes waiting for their user to sign in again; the sign-in screen
  /// mentions them.
  KeptChangesCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keptChangesCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keptChangesCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return keptChangesCount(ref);
  }
}

String _$keptChangesCountHash() => r'6850ff8b534fc97ee3efa9147206dde5eb89302b';
