import '../../domain/entities/ticket.dart';
import '../../domain/repositories/ticket_repository.dart';
import '../datasources/ticket_remote_datasource.dart';

class TicketRepositoryImpl implements TicketRepository {
  final TicketRemoteDatasource _datasource;

  const TicketRepositoryImpl(this._datasource);

  TicketUser _userFromJson(Map<String, dynamic> json) {
    return TicketUser(
      id: json['id'] as int,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String? ?? '',
    );
  }

  TicketAsset _assetFromJson(Map<String, dynamic> json) {
    return TicketAsset(
      id: json['id'] as int,
      name: json['name'] as String,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      serialNumber: json['serialNumber'] as String?,
    );
  }

  Ticket _fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'] as int,
      reference: json['reference'] as String,
      type: json['type'] as String,
      status: json['status'] as String,
      priority: json['priority'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      requester: _userFromJson(json['requester'] as Map<String, dynamic>),
      assignee: json['assignee'] != null
          ? _userFromJson(json['assignee'] as Map<String, dynamic>)
          : null,
      asset: json['asset'] != null
          ? _assetFromJson(json['asset'] as Map<String, dynamic>)
          : null,
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.parse(json['resolvedAt'] as String)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      comments: json['comments'] != null
          ? List<Map<String, dynamic>>.from(json['comments'] as List)
          : null,
    );
  }

  @override
  Future<List<Ticket>> getTickets({
    String? status,
    String? priority,
    String? type,
    int? assigneeId,
  }) async {
    final data = await _datasource.getTickets(
      status: status,
      priority: priority,
      type: type,
      assigneeId: assigneeId,
    );
    return data.map((e) => _fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<Ticket> getTicketById(int id) async {
    final data = await _datasource.getTicketById(id);
    return _fromJson(data);
  }

  @override
  Future<Ticket> createTicket({
    required String title,
    String? description,
    required String type,
    required String priority,
    int? assetId,
    int? assigneeId,
    String? dueDate,
  }) async {
    final data = await _datasource.createTicket(
      title: title,
      description: description,
      type: type,
      priority: priority,
      assetId: assetId,
      assigneeId: assigneeId,
      dueDate: dueDate,
    );
    return _fromJson(data);
  }

  @override
  Future<Ticket> updateTicket(
    int id, {
    String? title,
    String? description,
    String? status,
    String? priority,
    int? assigneeId,
    String? dueDate,
  }) async {
    final data = await _datasource.updateTicket(
      id,
      title: title,
      description: description,
      status: status,
      priority: priority,
      assigneeId: assigneeId,
      dueDate: dueDate,
    );
    return _fromJson(data);
  }

  @override
  Future<void> deleteTicket(int id) async {
    await _datasource.deleteTicket(id);
  }

  @override
  Future<void> addComment(int ticketId, String content) async {
    await _datasource.addComment(ticketId, content);
  }

  @override
  Future<Ticket> updateAsset(int id, int? assetId) async {
    final data = await _datasource.updateTicket(id, assetId: assetId);
    return _fromJson(data);
  }
}