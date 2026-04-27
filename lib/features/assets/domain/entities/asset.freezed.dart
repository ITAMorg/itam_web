// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asset.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Asset {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get serialNumber => throw _privateConstructorUsedError;
  String? get brand => throw _privateConstructorUsedError;
  String? get model => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get purchaseDate => throw _privateConstructorUsedError;
  DateTime? get warrantyEnd => throw _privateConstructorUsedError;
  AssetType get type => throw _privateConstructorUsedError;
  Supplier? get supplier => throw _privateConstructorUsedError;
  Location? get location => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  List<Map<String, dynamic>>? get tickets => throw _privateConstructorUsedError;
  List<Map<String, dynamic>>? get history => throw _privateConstructorUsedError;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssetCopyWith<Asset> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssetCopyWith<$Res> {
  factory $AssetCopyWith(Asset value, $Res Function(Asset) then) =
      _$AssetCopyWithImpl<$Res, Asset>;
  @useResult
  $Res call(
      {int id,
      String name,
      String? serialNumber,
      String? brand,
      String? model,
      String status,
      DateTime purchaseDate,
      DateTime? warrantyEnd,
      AssetType type,
      Supplier? supplier,
      Location? location,
      DateTime createdAt,
      DateTime updatedAt,
      List<Map<String, dynamic>>? tickets,
      List<Map<String, dynamic>>? history});

  $AssetTypeCopyWith<$Res> get type;
  $SupplierCopyWith<$Res>? get supplier;
  $LocationCopyWith<$Res>? get location;
}

/// @nodoc
class _$AssetCopyWithImpl<$Res, $Val extends Asset>
    implements $AssetCopyWith<$Res> {
  _$AssetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? serialNumber = freezed,
    Object? brand = freezed,
    Object? model = freezed,
    Object? status = null,
    Object? purchaseDate = null,
    Object? warrantyEnd = freezed,
    Object? type = null,
    Object? supplier = freezed,
    Object? location = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? tickets = freezed,
    Object? history = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      model: freezed == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      purchaseDate: null == purchaseDate
          ? _value.purchaseDate
          : purchaseDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      warrantyEnd: freezed == warrantyEnd
          ? _value.warrantyEnd
          : warrantyEnd // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AssetType,
      supplier: freezed == supplier
          ? _value.supplier
          : supplier // ignore: cast_nullable_to_non_nullable
              as Supplier?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      tickets: freezed == tickets
          ? _value.tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>?,
      history: freezed == history
          ? _value.history
          : history // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>?,
    ) as $Val);
  }

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssetTypeCopyWith<$Res> get type {
    return $AssetTypeCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplierCopyWith<$Res>? get supplier {
    if (_value.supplier == null) {
      return null;
    }

    return $SupplierCopyWith<$Res>(_value.supplier!, (value) {
      return _then(_value.copyWith(supplier: value) as $Val);
    });
  }

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $LocationCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AssetImplCopyWith<$Res> implements $AssetCopyWith<$Res> {
  factory _$$AssetImplCopyWith(
          _$AssetImpl value, $Res Function(_$AssetImpl) then) =
      __$$AssetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? serialNumber,
      String? brand,
      String? model,
      String status,
      DateTime purchaseDate,
      DateTime? warrantyEnd,
      AssetType type,
      Supplier? supplier,
      Location? location,
      DateTime createdAt,
      DateTime updatedAt,
      List<Map<String, dynamic>>? tickets,
      List<Map<String, dynamic>>? history});

  @override
  $AssetTypeCopyWith<$Res> get type;
  @override
  $SupplierCopyWith<$Res>? get supplier;
  @override
  $LocationCopyWith<$Res>? get location;
}

/// @nodoc
class __$$AssetImplCopyWithImpl<$Res>
    extends _$AssetCopyWithImpl<$Res, _$AssetImpl>
    implements _$$AssetImplCopyWith<$Res> {
  __$$AssetImplCopyWithImpl(
      _$AssetImpl _value, $Res Function(_$AssetImpl) _then)
      : super(_value, _then);

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? serialNumber = freezed,
    Object? brand = freezed,
    Object? model = freezed,
    Object? status = null,
    Object? purchaseDate = null,
    Object? warrantyEnd = freezed,
    Object? type = null,
    Object? supplier = freezed,
    Object? location = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? tickets = freezed,
    Object? history = freezed,
  }) {
    return _then(_$AssetImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      serialNumber: freezed == serialNumber
          ? _value.serialNumber
          : serialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      model: freezed == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      purchaseDate: null == purchaseDate
          ? _value.purchaseDate
          : purchaseDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      warrantyEnd: freezed == warrantyEnd
          ? _value.warrantyEnd
          : warrantyEnd // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AssetType,
      supplier: freezed == supplier
          ? _value.supplier
          : supplier // ignore: cast_nullable_to_non_nullable
              as Supplier?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      tickets: freezed == tickets
          ? _value._tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>?,
      history: freezed == history
          ? _value._history
          : history // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>?,
    ));
  }
}

/// @nodoc

class _$AssetImpl implements _Asset {
  const _$AssetImpl(
      {required this.id,
      required this.name,
      this.serialNumber,
      this.brand,
      this.model,
      required this.status,
      required this.purchaseDate,
      this.warrantyEnd,
      required this.type,
      this.supplier,
      this.location,
      required this.createdAt,
      required this.updatedAt,
      final List<Map<String, dynamic>>? tickets,
      final List<Map<String, dynamic>>? history})
      : _tickets = tickets,
        _history = history;

  @override
  final int id;
  @override
  final String name;
  @override
  final String? serialNumber;
  @override
  final String? brand;
  @override
  final String? model;
  @override
  final String status;
  @override
  final DateTime purchaseDate;
  @override
  final DateTime? warrantyEnd;
  @override
  final AssetType type;
  @override
  final Supplier? supplier;
  @override
  final Location? location;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<Map<String, dynamic>>? _tickets;
  @override
  List<Map<String, dynamic>>? get tickets {
    final value = _tickets;
    if (value == null) return null;
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Map<String, dynamic>>? _history;
  @override
  List<Map<String, dynamic>>? get history {
    final value = _history;
    if (value == null) return null;
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Asset(id: $id, name: $name, serialNumber: $serialNumber, brand: $brand, model: $model, status: $status, purchaseDate: $purchaseDate, warrantyEnd: $warrantyEnd, type: $type, supplier: $supplier, location: $location, createdAt: $createdAt, updatedAt: $updatedAt, tickets: $tickets, history: $history)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.serialNumber, serialNumber) ||
                other.serialNumber == serialNumber) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.warrantyEnd, warrantyEnd) ||
                other.warrantyEnd == warrantyEnd) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.supplier, supplier) ||
                other.supplier == supplier) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._tickets, _tickets) &&
            const DeepCollectionEquality().equals(other._history, _history));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      serialNumber,
      brand,
      model,
      status,
      purchaseDate,
      warrantyEnd,
      type,
      supplier,
      location,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_tickets),
      const DeepCollectionEquality().hash(_history));

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssetImplCopyWith<_$AssetImpl> get copyWith =>
      __$$AssetImplCopyWithImpl<_$AssetImpl>(this, _$identity);
}

abstract class _Asset implements Asset {
  const factory _Asset(
      {required final int id,
      required final String name,
      final String? serialNumber,
      final String? brand,
      final String? model,
      required final String status,
      required final DateTime purchaseDate,
      final DateTime? warrantyEnd,
      required final AssetType type,
      final Supplier? supplier,
      final Location? location,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      final List<Map<String, dynamic>>? tickets,
      final List<Map<String, dynamic>>? history}) = _$AssetImpl;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get serialNumber;
  @override
  String? get brand;
  @override
  String? get model;
  @override
  String get status;
  @override
  DateTime get purchaseDate;
  @override
  DateTime? get warrantyEnd;
  @override
  AssetType get type;
  @override
  Supplier? get supplier;
  @override
  Location? get location;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  List<Map<String, dynamic>>? get tickets;
  @override
  List<Map<String, dynamic>>? get history;

  /// Create a copy of Asset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssetImplCopyWith<_$AssetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
