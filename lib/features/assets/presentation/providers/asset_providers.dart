import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/asset_remote_datasource.dart';
import '../../data/repositories/asset_repository_impl.dart';
import '../../domain/repositories/asset_repository.dart';

final assetRemoteDatasourceProvider = Provider<AssetRemoteDatasource>((ref) {
  return AssetRemoteDatasource(ref.read(dioProvider));
});

final assetRepositoryProvider = Provider<AssetRepository>((ref) {
  return AssetRepositoryImpl(ref.read(assetRemoteDatasourceProvider));
});