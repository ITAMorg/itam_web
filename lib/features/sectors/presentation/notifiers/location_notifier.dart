import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/location.dart';
import '../providers/location_providers.dart';

part 'location_notifier.g.dart';

@riverpod
class LocationNotifier extends _$LocationNotifier {
  @override
  Future<List<Location>> build() async {
    return ref.read(locationRepositoryProvider).getLocations();
  }

  Future<void> createLocation({
    required String name,
    required String building,
    required int floor,
  }) async {
    await ref.read(locationRepositoryProvider).createLocation(
          name: name,
          building: building,
          floor: floor,
        );
    ref.invalidateSelf();
  }

  Future<void> updateLocation(
    int id, {
    String? name,
    String? building,
    int? floor,
  }) async {
    await ref.read(locationRepositoryProvider).updateLocation(
          id,
          name: name,
          building: building,
          floor: floor,
        );
    ref.invalidateSelf();
  }

  Future<void> deleteLocation(int id) async {
    await ref.read(locationRepositoryProvider).deleteLocation(id);
    ref.invalidateSelf();
  }
}