import 'package:flutter/material.dart';

class LightPage extends StatefulWidget {
  const LightPage({super.key});

  @override
  State<LightPage> createState() => _LightPageState();
}

class _LightPageState extends State<LightPage> {
  bool _lightOn = false;
  int _brightness = 50;
  int _blinkSpeed = 5;
  Color _selectedColor = Colors.white;
  String _lightMode = 'Solid';

  final List<String> _lightModes = ['Solid', 'Breathing', 'Flashing', 'Rainbow'];

  final List<Color> _colorPresets = [
    Colors.white,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.pink,
  ];

  void _toggleLight() {
    setState(() {
      _lightOn = !_lightOn;
    });
    print('Light: ${_lightOn ? "ON" : "OFF"}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Light Settings"),
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Power Toggle
            Center(
              child: Column(
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _lightOn
                          ? _selectedColor.withOpacity(_brightness / 100)
                          : Colors.grey[300],
                      boxShadow: _lightOn
                          ? [
                        BoxShadow(
                          color: _selectedColor.withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 10,
                        ),
                      ]
                          : [],
                    ),
                    child: Icon(
                      _lightOn ? Icons.lightbulb : Icons.lightbulb_outline,
                      size: 80,
                      color: _lightOn ? Colors.white : Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _toggleLight,
                    icon: Icon(_lightOn ? Icons.power_off : Icons.power),
                    label: Text(_lightOn ? 'Turn Off' : 'Turn On'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      backgroundColor: _lightOn ? Colors.red : Colors.green,
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Brightness Control (INTEGER)
            const Text(
              "Brightness",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                const Icon(Icons.brightness_low),
                Expanded(
                  child: Slider(
                    value: _brightness.toDouble(),
                    min: 0,
                    max: 100,
                    divisions: 100,
                    label: _brightness.toString(),
                    onChanged: _lightOn ? (value) {
                      setState(() {
                        _brightness = value.toInt();
                      });
                    } : null,
                  ),
                ),
                const Icon(Icons.brightness_high),
                SizedBox(
                  width: 50,
                  child: Text(
                    _brightness.toString(),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Blink Speed Control (INTEGER 1-10)
            const Text(
              "Blink Speed",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                const Icon(Icons.speed),
                Expanded(
                  child: Slider(
                    value: _blinkSpeed.toDouble(),
                    min: 1,
                    max: 10,
                    divisions: 9,
                    label: _blinkSpeed.toString(),
                    onChanged: _lightOn ? (value) {
                      setState(() {
                        _blinkSpeed = value.toInt();
                      });
                    } : null,
                  ),
                ),
                const Icon(Icons.fast_forward),
                SizedBox(
                  width: 50,
                  child: Text(
                    _blinkSpeed.toString(),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
            Text(
              'Speed: ${_blinkSpeed}/10',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Color Selection
            const Text(
              "Color",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _colorPresets.map((color) {
                final isSelected = _selectedColor == color;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedColor = color;
                    });
                    print('Color changed to: $color');
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.grey[300]!,
                        width: isSelected ? 3 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                          color: color.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ]
                          : [],
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white)
                        : null,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // Light Mode
            const Text(
              "Light Mode",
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
                value: _lightMode,
                isExpanded: true,
                underline: const SizedBox(),
                items: _lightModes.map((String mode) {
                  return DropdownMenuItem<String>(
                    value: mode,
                    child: Row(
                      children: [
                        Icon(_getModeIcon(mode), size: 20),
                        const SizedBox(width: 10),
                        Text(mode),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: _lightOn ? (String? newValue) {
                  setState(() {
                    _lightMode = newValue!;
                  });
                  print('Light mode: $_lightMode');
                } : null,
              ),
            ),

            const SizedBox(height: 30),

            // Quick Presets
            const Text(
              "Quick Presets",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildPresetButton('Reading', Colors.white, 80),
                _buildPresetButton('Relax', Colors.orange, 40),
                _buildPresetButton('Night', Colors.red, 20),
                _buildPresetButton('Party', Colors.purple, 100),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getModeIcon(String mode) {
    switch (mode) {
      case 'Solid':
        return Icons.circle;
      case 'Breathing':
        return Icons.air;
      case 'Flashing':
        return Icons.flash_on;
      case 'Rainbow':
        return Icons.palette;
      default:
        return Icons.lightbulb;
    }
  }

  Widget _buildPresetButton(String name, Color color, int brightness) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedColor = color;
          _brightness = brightness;
          _lightOn = true;
          _lightMode = 'Solid';
        });
        print('Preset applied: $name');
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      child: Text(
        name,
        style: TextStyle(
          color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white,
        ),
      ),
    );
  }
}