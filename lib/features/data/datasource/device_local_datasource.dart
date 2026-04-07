import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domian/entities/device_entity.dart';

class DeviceLocalDataSource {
  static const _key = 'devices';

  // encode each Device to a JSON string because SharedPreferences only supports List<String>.
  Future<void> saveDevices(List<Device> devices) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = devices.map((d) => jsonEncode(d.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }

  // this will restore the last known device list from storage.
  // also if nothing is stored yet (first launch), it will fall back to default devices.
  Future<List<Device>> loadDevices() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_key);
    if (jsonList == null || jsonList.isEmpty) return _defaultDevices(); // First launch fallback
    return jsonList
        .map((s) => Device.fromJson(jsonDecode(s)))
        .toList();
  }

  List<Device> _defaultDevices() => [
    Device(id: '1', name: 'Solar Panel A', isOnline: true, kwReading: 0.0),
    Device(id: '2', name: 'Wind Turbine B', isOnline: true, kwReading: 0.0),
    Device(id: '3', name: 'Battery Unit C', isOnline: false, kwReading: 0.0), // Offline device — kW won't update
    Device(id: '4', name: 'Grid Meter D', isOnline: true, kwReading: 0.0),
  ];
}