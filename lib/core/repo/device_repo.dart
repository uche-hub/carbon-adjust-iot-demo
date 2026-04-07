import 'dart:math';

import '../../features/data/datasource/device_local_datasource.dart';
import '../../features/domian/entities/device_entity.dart';

class DeviceRepository {
  final DeviceLocalDataSource _dataSource = DeviceLocalDataSource();
  final _random = Random();

  // Single entry point for loading devices
  Future<List<Device>> getDevices() => _dataSource.loadDevices();

  // this will Save updated devices after every stream
  Future<void> persistDevices(List<Device> devices) =>
      _dataSource.saveDevices(devices);

  Stream<List<Device>> streamDevices(List<Device> devices) async* {
    while (true) { // stream runs as long as the app is running
      await Future.delayed(const Duration(seconds: 2)); // Simulates a realistic sensor update interval
      final updated = devices.map((d) {
        if (!d.isOnline) return d;
        final newKw = double.parse(
          (_random.nextDouble() * 10).toStringAsFixed(2),
        );
        return d.copyWith(kwReading: newKw);
      }).toList();
      yield updated;
    }
  }
}