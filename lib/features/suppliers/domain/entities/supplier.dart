import 'package:freezed_annotation/freezed_annotation.dart';

part 'supplier.freezed.dart';

@freezed
class Supplier with _$Supplier {
  const factory Supplier({
    required int id,
    required String name,
    String? contactEmail,
    String? contactPhone,
    String? address,
  }) = _Supplier;
}