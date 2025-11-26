import 'ble_service.dart';

class LightService {
  final BleService _ble = BleService();

  void setBrightness(int value) {
    _ble.sendSensorConfig({"light_brightness": value});
  }

  void setBlinkSpeed(int speed) {
    _ble.sendSensorConfig({"blink_speed": speed});
  }
}
