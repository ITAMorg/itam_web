import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/ticket.dart';
import '../providers/ticket_providers.dart';
import '../notifiers/ticket_notifier.dart';

part 'ticket_detail_notifier.g.dart';

@riverpod
class TicketDetailNotifier extends _$TicketDetailNotifier {
  @override
  Future<Ticket> build(int id) async {
    return ref.read(ticketRepositoryProvider).getTicketById(id);
  }

  Future<void> updateStatus(String status) async {
    final ticket = state.valueOrNull;
    if (ticket == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final updated = await ref.read(ticketRepositoryProvider).updateTicket(
            ticket.id,
            status: status,
          );
      ref.invalidate(ticketNotifierProvider);
      return updated;
    });
  }

  Future<void> updateAssignee(int? assigneeId) async {
    final ticket = state.valueOrNull;
    if (ticket == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final updated = await ref.read(ticketRepositoryProvider).updateTicket(
            ticket.id,
            assigneeId: assigneeId,
          );
      ref.invalidate(ticketNotifierProvider);
      return updated;
    });
  }

  Future<void> addComment(String content) async {
    final ticket = state.valueOrNull;
    if (ticket == null) return;
    await ref.read(ticketRepositoryProvider).addComment(ticket.id, content);
    ref.invalidateSelf();
  }

  Future<void> updateAsset(int? assetId) async {
    final ticket = state.valueOrNull;
    if (ticket == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final updated = await ref.read(ticketRepositoryProvider).updateAsset(
            ticket.id,
            assetId,
          );
      ref.invalidate(ticketNotifierProvider);
      return updated;
    });
  }

  Future<void> updatePriority(String priority) async {
    final ticket = state.valueOrNull;
    if (ticket == null) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final updated = await ref.read(ticketRepositoryProvider).updateTicket(
            ticket.id,
            priority: priority,
          );
      ref.invalidate(ticketNotifierProvider);
      return updated;
    });
  }
}