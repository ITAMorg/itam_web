// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_detail_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$ticketDetailNotifierHash() =>
    r'a4d81d39ee4c1ca4dda752564ca31670a476f5fc';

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

abstract class _$TicketDetailNotifier
    extends BuildlessAutoDisposeAsyncNotifier<Ticket> {
  late final int id;

  FutureOr<Ticket> build(
    int id,
  );
}

/// See also [TicketDetailNotifier].
@ProviderFor(TicketDetailNotifier)
const ticketDetailNotifierProvider = TicketDetailNotifierFamily();

/// See also [TicketDetailNotifier].
class TicketDetailNotifierFamily extends Family<AsyncValue<Ticket>> {
  /// See also [TicketDetailNotifier].
  const TicketDetailNotifierFamily();

  /// See also [TicketDetailNotifier].
  TicketDetailNotifierProvider call(
    int id,
  ) {
    return TicketDetailNotifierProvider(
      id,
    );
  }

  @override
  TicketDetailNotifierProvider getProviderOverride(
    covariant TicketDetailNotifierProvider provider,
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
  String? get name => r'ticketDetailNotifierProvider';
}

/// See also [TicketDetailNotifier].
class TicketDetailNotifierProvider
    extends AutoDisposeAsyncNotifierProviderImpl<TicketDetailNotifier, Ticket> {
  /// See also [TicketDetailNotifier].
  TicketDetailNotifierProvider(
    int id,
  ) : this._internal(
          () => TicketDetailNotifier()..id = id,
          from: ticketDetailNotifierProvider,
          name: r'ticketDetailNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$ticketDetailNotifierHash,
          dependencies: TicketDetailNotifierFamily._dependencies,
          allTransitiveDependencies:
              TicketDetailNotifierFamily._allTransitiveDependencies,
          id: id,
        );

  TicketDetailNotifierProvider._internal(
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
  FutureOr<Ticket> runNotifierBuild(
    covariant TicketDetailNotifier notifier,
  ) {
    return notifier.build(
      id,
    );
  }

  @override
  Override overrideWith(TicketDetailNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: TicketDetailNotifierProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<TicketDetailNotifier, Ticket>
      createElement() {
    return _TicketDetailNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketDetailNotifierProvider && other.id == id;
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
mixin TicketDetailNotifierRef on AutoDisposeAsyncNotifierProviderRef<Ticket> {
  /// The parameter `id` of this provider.
  int get id;
}

class _TicketDetailNotifierProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<TicketDetailNotifier,
        Ticket> with TicketDetailNotifierRef {
  _TicketDetailNotifierProviderElement(super.provider);

  @override
  int get id => (origin as TicketDetailNotifierProvider).id;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
