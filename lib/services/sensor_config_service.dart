import 'ble_service.dart';

class SensorConfigService {
  final BleService _ble = BleService();

  void setRadarEnabled(String side, bool enabled) {
    _ble.sendSensorConfig({"radar_$side": enabled});
  }

  void setLidarEnabled(bool enabled) {
    _ble.sendSensorConfig({"lidar": enabled});
  }

  void setRange(int meters) {
    _ble.sendSensorConfig({"range": meters});
  }

  void setSensitivity(int level) {
    _ble.sendSensorConfig({"sensitivity": level});
  }
}
