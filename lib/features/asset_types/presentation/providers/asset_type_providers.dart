import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/asset_type_remote_datasource.dart';
import '../../data/repositories/asset_type_repository_impl.dart';
import '../../domain/repositories/asset_type_repository.dart';

final assetTypeRemoteDatasourceProvider = Provider<AssetTypeRemoteDatasource>((ref) {
  return AssetTypeRemoteDatasource(ref.read(dioProvider));
});

final assetTypeRepositoryProvider = Provider<AssetTypeRepository>((ref) {
  return AssetTypeRepositoryImpl(ref.read(assetTypeRemoteDatasourceProvider));
});