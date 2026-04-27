import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket.freezed.dart';

@freezed
class TicketUser with _$TicketUser {
  const factory TicketUser({
    required int id,
    required String firstName,
    required String lastName,
    required String email,
  }) = _TicketUser;

  const TicketUser._();
  String get fullName => '$firstName $lastName';
}

@freezed
class TicketAsset with _$TicketAsset {
  const factory TicketAsset({
    required int id,
    required String name,
    String? brand,
    String? model,
    String? serialNumber,
  }) = _TicketAsset;
}

@freezed
class Ticket with _$Ticket {
  const factory Ticket({
    required int id,
    required String reference,
    required String type,
    required String status,
    required String priority,
    required String title,
    String? description,
    required TicketUser requester,
    TicketUser? assignee,
    TicketAsset? asset,
    DateTime? dueDate,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    List<Map<String, dynamic>>? comments,
  }) = _Ticket;
}