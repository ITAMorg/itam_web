import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ticket.dart';
import '../providers/ticket_providers.dart';

part 'ticket_notifier.g.dart';

@riverpod
class TicketNotifier extends _$TicketNotifier {
  @override
  Future<List<Ticket>> build() async {
    return ref.read(ticketRepositoryProvider).getTickets();
  }

  Future<void> createTicket({
    required String title,
    String? description,
    required String type,
    required String priority,
    int? assetId,
    int? assigneeId,
    String? dueDate,
  }) async {
    await ref.read(ticketRepositoryProvider).createTicket(
          title: title,
          description: description,
          type: type,
          priority: priority,
          assetId: assetId,
          assigneeId: assigneeId,
          dueDate: dueDate,
        );
    ref.invalidateSelf();
  }

  Future<void> updateTicket(
    int id, {
    String? title,
    String? description,
    String? status,
    String? priority,
    int? assigneeId,
    String? dueDate,
  }) async {
    await ref.read(ticketRepositoryProvider).updateTicket(
          id,
          title: title,
          description: description,
          status: status,
          priority: priority,
          assigneeId: assigneeId,
          dueDate: dueDate,
        );
    ref.invalidateSelf();
  }

  Future<void> deleteTicket(int id) async {
    await ref.read(ticketRepositoryProvider).deleteTicket(id);
    ref.invalidateSelf();
  }
}