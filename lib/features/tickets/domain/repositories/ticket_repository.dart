import '../entities/ticket.dart';

abstract interface class TicketRepository {
  Future<List<Ticket>> getTickets({
    String? status,
    String? priority,
    String? type,
    int? assigneeId,
  });

  Future<Ticket> getTicketById(int id);

  Future<Ticket> createTicket({
    required String title,
    String? description,
    required String type,
    required String priority,
    int? assetId,
    int? assigneeId,
    String? dueDate,
  });

  Future<Ticket> updateTicket(
    int id, {
    String? title,
    String? description,
    String? status,
    String? priority,
    int? assigneeId,
    String? dueDate,
  });

  Future<void> deleteTicket(int id);

  Future<void> addComment(int ticketId, String content);
  
  Future<Ticket> updateAsset(int id, int? assetId);
}