import 'package:flutter/material.dart';

class SensorsPage extends StatefulWidget {
  const SensorsPage({super.key});

  @override
  State<SensorsPage> createState() => _SensorsPageState();
}

class _SensorsPageState extends State<SensorsPage> {
  // Enabled states
  bool _leftEnabled = false;
  bool _rightEnabled = false;
  bool _straightEnabled = false;

  // Ranges (formerly precision)
  double _leftRange = 1.0;
  int _leftIntensity = 5;

  double _rightRange = 1.0;
  int _rightIntensity = 5;

  double _straightRange = 1.0;
  int _straightIntensity = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sensors Settings"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Direction Controls",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // LEFT
            _buildDirectionControl(
              'Left',
              _leftEnabled,
                  (value) => setState(() => _leftEnabled = value),
              _leftRange,
                  (value) => setState(() => _leftRange = value),
              _leftIntensity,
                  (value) => setState(() => _leftIntensity = value),
            ),

            const Divider(height: 40, thickness: 2),

            // RIGHT
            _buildDirectionControl(
              'Right',
              _rightEnabled,
                  (value) => setState(() => _rightEnabled = value),
              _rightRange,
                  (value) => setState(() => _rightRange = value),
              _rightIntensity,
                  (value) => setState(() => _rightIntensity = value),
            ),

            const Divider(height: 40, thickness: 2),

            // STRAIGHT
            _buildDirectionControl(
              'Straight',
              _straightEnabled,
                  (value) => setState(() => _straightEnabled = value),
              _straightRange,
                  (value) => setState(() => _straightRange = value),
              _straightIntensity,
                  (value) => setState(() => _straightIntensity = value),
            ),

            const SizedBox(height: 40),

            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Calibrating sensors...')),
                    );
                  },
                  icon: const Icon(Icons.tune),
                  label: const Text('Calibrate'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    backgroundColor: Colors.teal,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _leftEnabled = false;
                      _rightEnabled = false;
                      _straightEnabled = false;

                      _leftRange = 1.0;
                      _leftIntensity = 5;

                      _rightRange = 1.0;
                      _rightIntensity = 5;

                      _straightRange = 1.0;
                      _straightIntensity = 5;
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset All'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    backgroundColor: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDirectionControl(
      String direction,
      bool enabled,
      ValueChanged<bool> onEnabledChanged,
      double range,
      ValueChanged<double> onRangeChanged,
      int intensity,
      ValueChanged<int> onIntensityChanged,
      ) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Direction Title + On/Off switch top-right
            Row(
              children: [
                Icon(
                  direction == 'Left'
                      ? Icons.arrow_back
                      : direction == 'Right'
                      ? Icons.arrow_forward
                      : Icons.arrow_upward,
                  color: Colors.teal,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    direction,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // On/Off switch
                Row(
                  children: [
                    const Text(
                      'On',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Switch(
                      value: enabled,
                      onChanged: onEnabledChanged,
                      activeColor: Colors.white,
                      activeTrackColor: Colors.teal,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Range Slider (previously Precision)
            const Text(
              'Range (m):',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                Expanded(
                  child: Slider(
                    value: range,
                    min: 1.0,
                    max: 20.0,
                    divisions: 19,
                    label: range.toStringAsFixed(1),
                    onChanged: enabled ? (value) => onRangeChanged(value) : null,
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: Text(
                    '${range.toStringAsFixed(1)} m',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Intensity Slider (1-10, integers)
            const Text(
              'Intensity:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                Expanded(
                  child: Slider(
                    value: intensity.toDouble(),
                    min: 1,
                    max: 10,
                    divisions: 9,
                    label: intensity.toString(),
                    onChanged: enabled ? (value) => onIntensityChanged(value.toInt()) : null,
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Text(
                    intensity.toString(),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
