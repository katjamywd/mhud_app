import 'package:flutter/material.dart';

class DropdownSelector extends StatelessWidget {
  final String label;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  const DropdownSelector({super.key, required this.label, required this.options, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    String selected = options.first;
    return Row(
      children: [
        Text("$label: "),
        DropdownButton<String>(
          value: selected,
          items: options.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
