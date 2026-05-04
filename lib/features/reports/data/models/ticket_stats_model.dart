import '../../domain/entities/ticket_stats.dart';

class TicketStatByPriorityModel {
  final String priority;
  final int count;

  const TicketStatByPriorityModel({required this.priority, required this.count});

  factory TicketStatByPriorityModel.fromJson(Map<String, dynamic> json) {
    return TicketStatByPriorityModel(
      priority: json['priority'] as String,
      count: json['count'] as int,
    );
  }

  TicketStatByPriority toEntity() =>
      TicketStatByPriority(priority: priority, count: count);
}

class TicketStatHighOpenModel {
  final int id;
  final String reference;
  final String title;
  final String status;
  final String priority;
  final DateTime createdAt;
  final String? assigneeFirstName;
  final String? assigneeLastName;
  final String? assetName;

  const TicketStatHighOpenModel({
    required this.id,
    required this.reference,
    required this.title,
    required this.status,
    required this.priority,
    required this.createdAt,
    this.assigneeFirstName,
    this.assigneeLastName,
    this.assetName,
  });

  factory TicketStatHighOpenModel.fromJson(Map<String, dynamic> json) {
    final assignee = json['assignee'] as Map<String, dynamic>?;
    final asset = json['asset'] as Map<String, dynamic>?;
    return TicketStatHighOpenModel(
      id: json['id'] as int,
      reference: json['reference'] as String,
      title: json['title'] as String,
      status: json['status'] as String,
      priority: json['priority'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      assigneeFirstName: assignee?['firstName'] as String?,
      assigneeLastName: assignee?['lastName'] as String?,
      assetName: asset?['name'] as String?,
    );
  }

  TicketStatHighOpen toEntity() => TicketStatHighOpen(
        id: id,
        reference: reference,
        title: title,
        status: status,
        priority: priority,
        createdAt: createdAt,
        assigneeFirstName: assigneeFirstName,
        assigneeLastName: assigneeLastName,
        assetName: assetName,
      );
}

class TicketStatsModel {
  final int openThisMonth;
  final int resolvedThisMonth;
  final int unassigned;
  final List<TicketStatByPriorityModel> byPriority;
  final List<TicketStatHighOpenModel> highOpenTickets;

  const TicketStatsModel({
    required this.openThisMonth,
    required this.resolvedThisMonth,
    required this.unassigned,
    required this.byPriority,
    required this.highOpenTickets,
  });

  factory TicketStatsModel.fromJson(Map<String, dynamic> json) {
    return TicketStatsModel(
      openThisMonth: json['openThisMonth'] as int,
      resolvedThisMonth: json['resolvedThisMonth'] as int,
      unassigned: json['unassigned'] as int,
      byPriority: (json['byPriority'] as List)
          .map((e) => TicketStatByPriorityModel.fromJson(e))
          .toList(),
      highOpenTickets: (json['highOpenTickets'] as List)
          .map((e) => TicketStatHighOpenModel.fromJson(e))
          .toList(),
    );
  }

  TicketStats toEntity() => TicketStats(
        openThisMonth: openThisMonth,
        resolvedThisMonth: resolvedThisMonth,
        unassigned: unassigned,
        byPriority: byPriority.map((e) => e.toEntity()).toList(),
        highOpenTickets: highOpenTickets.map((e) => e.toEntity()).toList(),
      );
}