import 'package:dio/dio.dart';
import '../models/reports_model.dart';
import '../models/asset_stats_model.dart';
import '../models/ticket_stats_model.dart';
import '../models/technician_stats_model.dart';

abstract interface class StatsRemoteDatasource {
  Future<DashboardStatsModel> getDashboardStats();
  Future<AssetStatsModel> getAssetStats();
  Future<TicketStatsModel> getTicketStats();
  Future<List<TechnicianStatModel>> getTechnicianStats();
}

class StatsRemoteDatasourceImpl implements StatsRemoteDatasource {
  final Dio dio;

  StatsRemoteDatasourceImpl(this.dio);

  @override
  Future<DashboardStatsModel> getDashboardStats() async {
    final response = await dio.get('/stats/dashboard');
    return DashboardStatsModel.fromJson(response.data);
  }

  @override
  Future<AssetStatsModel> getAssetStats() async {
    final response = await dio.get('/stats/assets');
    return AssetStatsModel.fromJson(response.data);
  }

  @override
  Future<TicketStatsModel> getTicketStats() async {
    final response = await dio.get('/stats/tickets');
    return TicketStatsModel.fromJson(response.data);
  }

  @override
  Future<List<TechnicianStatModel>> getTechnicianStats() async {
    final response = await dio.get('/stats/technicians');
    return (response.data as List)
        .map((e) => TechnicianStatModel.fromJson(e))
        .toList();
  }
}