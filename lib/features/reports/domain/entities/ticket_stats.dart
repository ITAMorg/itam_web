class TicketStatByPriority {
  final String priority;
  final int count;

  const TicketStatByPriority({required this.priority, required this.count});
}

class TicketStatHighOpen {
  final int id;
  final String reference;
  final String title;
  final String status;
  final String priority;
  final DateTime createdAt;
  final String? assigneeFirstName;
  final String? assigneeLastName;
  final String? assetName;

  const TicketStatHighOpen({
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

  String get assigneeName => assigneeFirstName != null && assigneeLastName != null
      ? '$assigneeFirstName $assigneeLastName'
      : 'Non assigné';
}

class TicketStats {
  final int openThisMonth;
  final int resolvedThisMonth;
  final int unassigned;
  final List<TicketStatByPriority> byPriority;
  final List<TicketStatHighOpen> highOpenTickets;

  const TicketStats({
    required this.openThisMonth,
    required this.resolvedThisMonth,
    required this.unassigned,
    required this.byPriority,
    required this.highOpenTickets,
  });
}