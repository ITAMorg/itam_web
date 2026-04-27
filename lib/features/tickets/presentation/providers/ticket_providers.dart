import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/ticket_remote_datasource.dart';
import '../../data/repositories/ticket_repository_impl.dart';
import '../../domain/repositories/ticket_repository.dart';

final ticketRemoteDatasourceProvider = Provider<TicketRemoteDatasource>((ref) {
  return TicketRemoteDatasource(ref.read(dioProvider));
});

final ticketRepositoryProvider = Provider<TicketRepository>((ref) {
  return TicketRepositoryImpl(ref.read(ticketRemoteDatasourceProvider));
});