class BleService {
  // Singleton pattern
  static final BleService _instance = BleService._internal();
  factory BleService() => _instance;
  BleService._internal();

  bool isConnected = false;

  Future<void> connect() async {
    // TODO: implement BLE connection to Pi Pico W
    isConnected = true;
    print("BLE connected");
  }

  void disconnect() {
    isConnected = false;
    print("BLE disconnected");
  }

  void subscribeToCrashNotifications(Function(String) onData) {
    // TODO: call onData("Crash") when notification arrives
    print("Subscribed to crash notifications");
  }

  void sendSensorConfig(Map<String, dynamic> config) {
    // TODO: send sensor settings to hardware
    print("Sensor config sent: $config");
  }
}
