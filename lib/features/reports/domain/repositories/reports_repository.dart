import '../entities/reports.dart';
import '../entities/asset_stats.dart';
import '../entities/ticket_stats.dart';
import '../entities/technician_stats.dart';

abstract interface class StatsRepository {
  Future<DashboardStats> getDashboardStats();
  Future<AssetStats> getAssetStats();
  Future<TicketStats> getTicketStats();
  Future<List<TechnicianStat>> getTechnicianStats();
}