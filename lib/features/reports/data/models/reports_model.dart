import '../../domain/entities/reports.dart';

class DashboardStatsModel {
  final int totalAssets;
  final int brokenAssets;
  final int openTickets;
  final int highOpenTickets;

  const DashboardStatsModel({
    required this.totalAssets,
    required this.brokenAssets,
    required this.openTickets,
    required this.highOpenTickets,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      totalAssets: json['totalAssets'] as int,
      brokenAssets: json['brokenAssets'] as int,
      openTickets: json['openTickets'] as int,
      highOpenTickets: json['highOpenTickets'] as int,
    );
  }

  DashboardStats toEntity() {
    return DashboardStats(
      totalAssets: totalAssets,
      brokenAssets: brokenAssets,
      openTickets: openTickets,
      highOpenTickets: highOpenTickets,
    );
  }
}