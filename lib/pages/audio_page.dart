import 'package:flutter/material.dart';

class AudioPage extends StatefulWidget {
  const AudioPage({super.key});

  @override
  State<AudioPage> createState() => _AudioPageState();
}

class _AudioPageState extends State<AudioPage> {
  double _volume = 50.0;
  double _bass = 0.0;
  double _treble = 0.0;
  bool _isPlaying = false;

  String _selectedAlert = 'Default';
  String _selectedSound = 'Sound 1';

  final List<String> _alertSounds = [
    'Default',
    'Chime',
    'Bell',
    'Beep',
    'Notification',
    'Alarm',
  ];

  final List<String> _soundOptions = [
    'Sound 1',
    'Sound 2',
    'Sound 3',
    'Sound 4',
    'Sound 5',
  ];

  void _playPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    print('Audio ${_isPlaying ? "playing" : "paused"}');
  }

  void _stop() {
    setState(() {
      _isPlaying = false;
    });

    print('Audio stopped');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Audio Settings"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Volume
            const Text("Volume",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Row(
              children: [
                const Icon(Icons.volume_down),
                Expanded(
                  child: Slider(
                    value: _volume,
                    min: 0,
                    max: 100,
                    divisions: 100,
                    label: _volume.round().toString(),
                    onChanged: (value) {
                      setState(() {
                        _volume = value;
                      });
                    },
                  ),
                ),
                const Icon(Icons.volume_up),
              ],
            ),
            Text('Volume: ${_volume.round()}%',
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 30),

            // Bass
            const Text("Bass",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Slider(
              value: _bass,
              min: -10,
              max: 10,
              divisions: 20,
              label: _bass.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _bass = value;
                });
              },
            ),
            Text('Bass: ${_bass.toStringAsFixed(1)}',
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 30),

            // Treble
            const Text("Treble",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Slider(
              value: _treble,
              min: -10,
              max: 10,
              divisions: 20,
              label: _treble.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _treble = value;
                });
              },
            ),
            Text('Treble: ${_treble.toStringAsFixed(1)}',
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 30),

            // ALERT SOUND DROPDOWN
            const Text("Alert Sound",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: _selectedAlert,
                isExpanded: true,
                underline: const SizedBox(),
                items: _alertSounds.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() => _selectedAlert = newValue!);
                },
              ),
            ),

            const SizedBox(height: 30),

            // *** NEW SOUND DROPDOWN ***
            const Text("Sounds",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<String>(
                value: _selectedSound,
                isExpanded: true,
                underline: const SizedBox(),
                items: _soundOptions.map((String sound) {
                  return DropdownMenuItem<String>(
                    value: sound,
                    child: Row(
                      children: [
                        const Icon(Icons.audiotrack, size: 20),
                        const SizedBox(width: 10),
                        Text(sound),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() => _selectedSound = newValue!);
                  print('Selected sound: $_selectedSound');
                },
              ),
            ),

            const SizedBox(height: 30),

            // PLAYBACK BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _playPause,
                  icon:
                  Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  label: Text(_isPlaying ? 'Pause' : 'Play'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _stop,
                  icon: const Icon(Icons.stop),
                  label: const Text('Stop'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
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
