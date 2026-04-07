import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/provider/device_notifer.dart';
import '../widgets/device_card.dart';

class DeviceListScreen extends ConsumerWidget {
  const DeviceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceState = ref.watch(deviceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Carbon-Adjust IoT Devices'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: deviceState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (devices) => Column(
          children: [

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: Colors.blueAccent.withValues(alpha: 0.08),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Devices: ${devices.length}'),
                  Text(
                    'Online: ${devices.where((d) => d.isOnline).length}',
                    style: const TextStyle(color: Colors.green),
                  ),
                  Text(
                    'Offline: ${devices.where((d) => !d.isOnline).length}',
                    style: const TextStyle(color: Colors.red),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: devices.length,
                itemBuilder: (context, index) =>
                    DeviceCard(device: devices[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}