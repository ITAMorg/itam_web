import '../entities/location.dart';

abstract interface class LocationRepository {
  Future<List<Location>> getLocations();
  Future<Location> createLocation({
    required String name,
    required String building,
    required int floor,
  });
  Future<Location> updateLocation(
    int id, {
    String? name,
    String? building,
    int? floor,
  });
  Future<void> deleteLocation(int id);
}