import 'package:flutter/material.dart';

class DisplayPage extends StatefulWidget {
  const DisplayPage({super.key});

  @override
  State<DisplayPage> createState() => _DisplayPageState();
}

class _DisplayPageState extends State<DisplayPage> {
  double _screenBrightness = 75.0;
  bool _autoBrightness = false;
  bool _nightMode = false;
  bool _alwaysOn = false;
  String _orientation = 'Auto';
  String _resolution = '1080p';
  int _timeout = 30;

  // Battery state (display only; replace with real value later)
  int _batteryLevel = 85;

  final List<String> _orientations = ['Auto', 'Portrait', 'Landscape'];
  final List<String> _resolutions = ['720p', '1080p', '1440p', '4K'];
  final List<int> _timeoutOptions = [15, 30, 60, 120, 300];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Display Settings"),
        backgroundColor: Colors.indigo,
        actions: [
          // Battery icon + percentage in app bar (compact)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Icon(_batteryIcon(), color: _batteryColor()),
                const SizedBox(width: 6),
                Text('$_batteryLevel%', style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Horizontal panel with battery info (larger display)
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Icon(_batteryIcon(), size: 36, color: _batteryColor()),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Battery',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text('$_batteryLevel% remaining', style: const TextStyle(color: Colors.grey)),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 180,
                          child: LinearProgressIndicator(
                            value: _batteryLevel / 100.0,
                            backgroundColor: Colors.grey.shade300,
                            color: _batteryColor(),
                            minHeight: 8,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Quick action (simulate discharge/charge)
                    Column(
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _batteryLevel = (_batteryLevel - 5).clamp(0, 100);
                            });
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _batteryLevel = (_batteryLevel + 5).clamp(0, 100);
                            });
                          },
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Screen Brightness
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.brightness_6, color: Colors.indigo),
                        const SizedBox(width: 10),
                        const Text(
                          'Screen Brightness',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.brightness_low, size: 20),
                        Expanded(
                          child: Slider(
                            value: _screenBrightness,
                            min: 0,
                            max: 100,
                            divisions: 100,
                            label: _screenBrightness.round().toString(),
                            onChanged: _autoBrightness
                                ? null
                                : (value) {
                              setState(() {
                                _screenBrightness = value;
                              });
                            },
                          ),
                        ),
                        const Icon(Icons.brightness_high, size: 20),
                      ],
                    ),
                    Text(
                      'Brightness: ${_screenBrightness.round()}%',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Auto Brightness
            Card(
              elevation: 3,
              child: SwitchListTile(
                title: const Text('Auto Brightness'),
                subtitle: const Text('Adjust brightness automatically'),
                secondary: const Icon(Icons.auto_awesome, color: Colors.indigo),
                value: _autoBrightness,
                onChanged: (value) {
                  setState(() {
                    _autoBrightness = value;
                  });
                  print('Auto brightness: ${value ? "ON" : "OFF"}');
                },
              ),
            ),

            const SizedBox(height: 15),

            // Night Mode
            Card(
              elevation: 3,
              child: SwitchListTile(
                title: const Text('Night Mode'),
                subtitle: const Text('Reduce blue light'),
                secondary: const Icon(Icons.nightlight_round, color: Colors.indigo),
                value: _nightMode,
                onChanged: (value) {
                  setState(() {
                    _nightMode = value;
                  });
                  print('Night mode: ${value ? "ON" : "OFF"}');
                },
              ),
            ),

            const SizedBox(height: 15),

            // Always On Display
            Card(
              elevation: 3,
              child: SwitchListTile(
                title: const Text('Always On Display'),
                subtitle: const Text('Show clock when screen is off'),
                secondary: const Icon(Icons.access_time, color: Colors.indigo),
                value: _alwaysOn,
                onChanged: (value) {
                  setState(() {
                    _alwaysOn = value;
                  });
                  print('Always on: ${value ? "ON" : "OFF"}');
                },
              ),
            ),

            const SizedBox(height: 25),

            // Screen Orientation
            const Text(
              "Screen Orientation",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: _orientation,
                isExpanded: true,
                underline: const SizedBox(),
                items: _orientations.map((String orientation) {
                  return DropdownMenuItem<String>(
                    value: orientation,
                    child: Row(
                      children: [
                        Icon(_getOrientationIcon(orientation), size: 20),
                        const SizedBox(width: 10),
                        Text(orientation),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _orientation = newValue!;
                  });
                  print('Orientation: $_orientation');
                },
              ),
            ),

            const SizedBox(height: 25),

            // Resolution
            const Text(
              "Resolution",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: _resolutions.map((res) {
                final isSelected = _resolution == res;
                return ChoiceChip(
                  label: Text(res),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _resolution = res;
                    });
                    print('Resolution: $res');
                  },
                  selectedColor: Colors.indigo,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // Screen Timeout
            const Text(
              "Screen Timeout",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<int>(
                value: _timeout,
                isExpanded: true,
                underline: const SizedBox(),
                items: _timeoutOptions.map((int seconds) {
                  return DropdownMenuItem<int>(
                    value: seconds,
                    child: Text(_formatTimeout(seconds)),
                  );
                }).toList(),
                onChanged: (int? newValue) {
                  setState(() {
                    _timeout = newValue!;
                  });
                  print('Timeout: $_timeout seconds');
                },
              ),
            ),

            const SizedBox(height: 30),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _screenBrightness = 75.0;
                      _autoBrightness = false;
                      _nightMode = false;
                      _alwaysOn = false;
                      _orientation = 'Auto';
                      _resolution = '1080p';
                      _timeout = 30;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Settings reset to defaults')),
                    );
                  },
                  icon: const Icon(Icons.restore),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    backgroundColor: Colors.orange,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Display settings applied')),
                    );
                    print('Applying display settings...');
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Apply'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getOrientationIcon(String orientation) {
    switch (orientation) {
      case 'Portrait':
        return Icons.stay_current_portrait;
      case 'Landscape':
        return Icons.stay_current_landscape;
      default:
        return Icons.screen_rotation;
    }
  }

  String _formatTimeout(int seconds) {
    if (seconds < 60) {
      return '$seconds seconds';
    } else if (seconds == 60) {
      return '1 minute';
    } else if (seconds < 3600) {
      return '${seconds ~/ 60} minutes';
    } else {
      return 'Never';
    }
  }

  IconData _batteryIcon() {
    if (_batteryLevel >= 90) return Icons.battery_full;
    if (_batteryLevel >= 70) return Icons.battery_6_bar;
    if (_batteryLevel >= 40) return Icons.battery_5_bar;
    if (_batteryLevel >= 15) return Icons.battery_alert;
    return Icons.battery_0_bar;
  }

  Color _batteryColor() {
    if (_batteryLevel >= 70) return Colors.green;
    if (_batteryLevel >= 40) return Colors.amber;
    return Colors.red;
  }
}
