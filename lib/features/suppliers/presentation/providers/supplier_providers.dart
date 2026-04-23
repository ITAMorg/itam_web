import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/supplier_remote_datasource.dart';
import '../../data/repositories/supplier_repository_impl.dart';
import '../../domain/repositories/supplier_repository.dart';

final supplierRemoteDatasourceProvider = Provider<SupplierRemoteDatasource>((ref) {
  return SupplierRemoteDatasource(ref.read(dioProvider));
});

final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  return SupplierRepositoryImpl(ref.read(supplierRemoteDatasourceProvider));
});