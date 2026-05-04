import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/reports.dart';
import '../../domain/entities/asset_stats.dart';
import '../../data/datasources/reports_remote_datasource.dart';
import '../../data/repositories/reports_repository_impl.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/ticket_stats.dart';
import '../../domain/entities/technician_stats.dart';

part 'reports_provider.g.dart';

@riverpod
Future<DashboardStats> dashboardStats(Ref ref) async {
  final dio = ref.watch(dioProvider);
  final datasource = StatsRemoteDatasourceImpl(dio);
  final repository = StatsRepositoryImpl(datasource);
  return repository.getDashboardStats();
}

@riverpod
Future<AssetStats> assetStats(Ref ref) async {
  final dio = ref.watch(dioProvider);
  final datasource = StatsRemoteDatasourceImpl(dio);
  final repository = StatsRepositoryImpl(datasource);
  return repository.getAssetStats();
}

@riverpod
Future<TicketStats> ticketStats(Ref ref) async {
  final dio = ref.watch(dioProvider);
  final datasource = StatsRemoteDatasourceImpl(dio);
  final repository = StatsRepositoryImpl(datasource);
  return repository.getTicketStats();
}

@riverpod
Future<List<TechnicianStat>> technicianStats(Ref ref) async {
  final dio = ref.watch(dioProvider);
  final datasource = StatsRemoteDatasourceImpl(dio);
  final repository = StatsRepositoryImpl(datasource);
  return repository.getTechnicianStats();
}