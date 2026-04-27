import 'package:dio/dio.dart';

class TicketRemoteDatasource {
  final Dio _dio;

  const TicketRemoteDatasource(this._dio);

  Future<Map<String, dynamic>> addComment(int ticketId, String content) async {
    final response = await _dio.post(
      '/tickets/$ticketId/actions',
      data: {'content': content},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<List<dynamic>> getTickets({
    String? status,
    String? priority,
    String? type,
    int? assigneeId,
  }) async {
    final response = await _dio.get(
      '/tickets',
      queryParameters: {
        if (status != null) 'status': status,
        if (priority != null) 'priority': priority,
        if (type != null) 'type': type,
        if (assigneeId != null) 'assigneeId': assigneeId,
      },
    );
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getTicketById(int id) async {
    final response = await _dio.get('/tickets/$id');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createTicket({
    required String title,
    String? description,
    required String type,
    required String priority,
    int? assetId,
    int? assigneeId,
    String? dueDate,
  }) async {
    final response = await _dio.post(
      '/tickets',
      data: {
        'title': title,
        if (description != null) 'description': description,
        'type': type,
        'priority': priority,
        if (assetId != null) 'assetId': assetId,
        if (assigneeId != null) 'assigneeId': assigneeId,
        if (dueDate != null) 'dueDate': dueDate,
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateTicket(
    int id, {
    String? title,
    String? description,
    String? status,
    String? priority,
    int? assigneeId,
    String? dueDate,
    int? assetId, // ← ajoute
  }) async {
    final response = await _dio.patch(
      '/tickets/$id',
      data: {
        if (title != null) 'title': title,
        if (description != null) 'description': description,
        if (status != null) 'status': status,
        if (priority != null) 'priority': priority,
        if (assigneeId != null) 'assigneeId': assigneeId,
        if (dueDate != null) 'dueDate': dueDate,
        if (assetId != null) 'assetId': assetId, // ← ajoute
      },
    );
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteTicket(int id) async {
    await _dio.delete('/tickets/$id');
  }
}