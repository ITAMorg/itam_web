import '../../domain/entities/reports.dart';
import '../../domain/entities/asset_stats.dart';
import '../../domain/repositories/reports_repository.dart';
import '../datasources/reports_remote_datasource.dart';
import '../../domain/entities/ticket_stats.dart';
import '../../domain/entities/technician_stats.dart';

class StatsRepositoryImpl implements StatsRepository {
  final StatsRemoteDatasource datasource;

  StatsRepositoryImpl(this.datasource);

  @override
  Future<DashboardStats> getDashboardStats() async {
    final model = await datasource.getDashboardStats();
    return model.toEntity();
  }

  @override
  Future<AssetStats> getAssetStats() async {
    final model = await datasource.getAssetStats();
    return model.toEntity();
  }

  @override
  Future<TicketStats> getTicketStats() async {
    final model = await datasource.getTicketStats();
    return model.toEntity();
  }

  @override
  Future<List<TechnicianStat>> getTechnicianStats() async {
    final models = await datasource.getTechnicianStats();
    return models.map((e) => e.toEntity()).toList();
  }
}