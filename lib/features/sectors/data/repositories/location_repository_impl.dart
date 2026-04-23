import '../../domain/entities/location.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_remote_datasource.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDatasource _datasource;

  const LocationRepositoryImpl(this._datasource);

  Location _fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] as int,
      name: json['name'] as String,
      building: json['building'] as String,
      floor: json['floor'] as int,
    );
  }

  @override
  Future<List<Location>> getLocations() async {
    final data = await _datasource.getLocations();
    return data.map((e) => _fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<Location> createLocation({
    required String name,
    required String building,
    required int floor,
  }) async {
    final data = await _datasource.createLocation(
      name: name,
      building: building,
      floor: floor,
    );
    return _fromJson(data);
  }

  @override
  Future<Location> updateLocation(
    int id, {
    String? name,
    String? building,
    int? floor,
  }) async {
    final data = await _datasource.updateLocation(
      id,
      name: name,
      building: building,
      floor: floor,
    );
    return _fromJson(data);
  }

  @override
  Future<void> deleteLocation(int id) async {
    await _datasource.deleteLocation(id);
  }
}