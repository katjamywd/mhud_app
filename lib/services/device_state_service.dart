import 'ble_service.dart';

class DeviceStateService {
  final BleService _ble = BleService();

  int getBatteryLevel() {
    // TODO: return battery level from device
    return 85; // placeholder
  }

  int getDisplayBrightness() {
    // TODO: get display brightness from device
    return 70; // placeholder
  }

  bool isConnected() => _ble.isConnected;
}
