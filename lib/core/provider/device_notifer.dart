import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/domian/entities/device_entity.dart';
import '../repo/device_repo.dart';

final deviceRepositoryProvider = Provider<DeviceRepository>(
      (ref) => DeviceRepository(),
);

// Handles AsyncValue which automatically handles loading/error/data states.
class DeviceNotifier extends AsyncNotifier<List<Device>> {
  StreamSubscription? _subscription;

  @override
  Future<List<Device>> build() async {
    final repo = ref.read(deviceRepositoryProvider);
    final devices = await repo.getDevices();

    await repo.persistDevices(devices);

    // If build() is called again, we avoid duplicate streams
    _subscription?.cancel();
    _subscription = repo.streamDevices(devices).listen((updatedDevices) {
      state = AsyncData(updatedDevices);
      repo.persistDevices(updatedDevices);
    });

    ref.onDispose(() => _subscription?.cancel());

    return devices; // Initial state before the stream emits its first value
  }
}

final deviceProvider =
AsyncNotifierProvider<DeviceNotifier, List<Device>>(DeviceNotifier.new);