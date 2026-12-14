// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Notices)
final noticesProvider = NoticesProvider._();

final class NoticesProvider
    extends $AsyncNotifierProvider<Notices, List<Notice>> {
  NoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesHash();

  @$internal
  @override
  Notices create() => Notices();
}

String _$noticesHash() => r'e2628f0aceee8ddca508a0880356fb5e2aa83ff9';

abstract class _$Notices extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(UnreadOnly)
final unreadOnlyProvider = UnreadOnlyProvider._();

final class UnreadOnlyProvider extends $NotifierProvider<UnreadOnly, bool> {
  UnreadOnlyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadOnlyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadOnlyHash();

  @$internal
  @override
  UnreadOnly create() => UnreadOnly();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$unreadOnlyHash() => r'877dc8bf25eae7d5c98e1a2e8ff81ddce6b3af3d';

abstract class _$UnreadOnly extends $Notifier<bool> {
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

/// The one card that is open, if any.

@ProviderFor(ExpandedId)
final expandedIdProvider = ExpandedIdProvider._();

/// The one card that is open, if any.
final class ExpandedIdProvider extends $NotifierProvider<ExpandedId, String?> {
  /// The one card that is open, if any.
  ExpandedIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedIdHash();

  @$internal
  @override
  ExpandedId create() => ExpandedId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$expandedIdHash() => r'dab6d81008f1847333f8da415bec3992214b53b9';

/// The one card that is open, if any.

abstract class _$ExpandedId extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
