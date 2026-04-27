// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_detail_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$assetDetailNotifierHash() =>
    r'26975c95271dd057d27a7767a3406aa11872691e';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$AssetDetailNotifier
    extends BuildlessAutoDisposeAsyncNotifier<Asset> {
  late final int id;

  FutureOr<Asset> build(
    int id,
  );
}

/// See also [AssetDetailNotifier].
@ProviderFor(AssetDetailNotifier)
const assetDetailNotifierProvider = AssetDetailNotifierFamily();

/// See also [AssetDetailNotifier].
class AssetDetailNotifierFamily extends Family<AsyncValue<Asset>> {
  /// See also [AssetDetailNotifier].
  const AssetDetailNotifierFamily();

  /// See also [AssetDetailNotifier].
  AssetDetailNotifierProvider call(
    int id,
  ) {
    return AssetDetailNotifierProvider(
      id,
    );
  }

  @override
  AssetDetailNotifierProvider getProviderOverride(
    covariant AssetDetailNotifierProvider provider,
  ) {
    return call(
      provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'assetDetailNotifierProvider';
}

/// See also [AssetDetailNotifier].
class AssetDetailNotifierProvider
    extends AutoDisposeAsyncNotifierProviderImpl<AssetDetailNotifier, Asset> {
  /// See also [AssetDetailNotifier].
  AssetDetailNotifierProvider(
    int id,
  ) : this._internal(
          () => AssetDetailNotifier()..id = id,
          from: assetDetailNotifierProvider,
          name: r'assetDetailNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$assetDetailNotifierHash,
          dependencies: AssetDetailNotifierFamily._dependencies,
          allTransitiveDependencies:
              AssetDetailNotifierFamily._allTransitiveDependencies,
          id: id,
        );

  AssetDetailNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  FutureOr<Asset> runNotifierBuild(
    covariant AssetDetailNotifier notifier,
  ) {
    return notifier.build(
      id,
    );
  }

  @override
  Override overrideWith(AssetDetailNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: AssetDetailNotifierProvider._internal(
        () => create()..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<AssetDetailNotifier, Asset>
      createElement() {
    return _AssetDetailNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AssetDetailNotifierProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AssetDetailNotifierRef on AutoDisposeAsyncNotifierProviderRef<Asset> {
  /// The parameter `id` of this provider.
  int get id;
}

class _AssetDetailNotifierProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<AssetDetailNotifier, Asset>
    with AssetDetailNotifierRef {
  _AssetDetailNotifierProviderElement(super.provider);

  @override
  int get id => (origin as AssetDetailNotifierProvider).id;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
