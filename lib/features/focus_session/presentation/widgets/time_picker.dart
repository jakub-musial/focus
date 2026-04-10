import 'package:flutter/material.dart';

class TimePicker extends StatefulWidget {
  const TimePicker({super.key});

  @override
  State<TimePicker> createState() => _TimePickerState();
}

class _TimePickerState extends State<TimePicker> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTimeWheel(
          values: List.generate(24, (index) => index),
          onChanged: (value) {
            // Handle hour change
          },
        ),
        const Text(' : '),
        _buildTimeWheel(
          values: List.generate(60, (index) => index),
          onChanged: (value) {
            // Handle minute change
          },
        ),
        const Text(' : '),
        _buildTimeWheel(
          values: List.generate(60, (index) => index),
          onChanged: (value) {
            // Handle second change
          },
        ),
      ],
    );
  }

  Widget _buildTimeWheel({
    required List<int> values,
    required ValueChanged<int> onChanged,
  }) {
    return SizedBox(
      width: 80,
      height: 200,
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent, // Top fade-out color
              Colors.black, // Middle fully visible color
              Colors.transparent, // Bottom fade-out color
            ],
            stops: const [0.2, 0.5, 0.8],
          ).createShader(bounds);
        },
        blendMode: BlendMode.dstIn,
        child: ListWheelScrollView(
          itemExtent: 30,
          diameterRatio: .8,
          onSelectedItemChanged: onChanged,
          physics: const FixedExtentScrollPhysics(),
          children: values.map((value) {
            return Center(
              child: Text(
                value.toString().padLeft(2, '0'),
                style: const TextStyle(fontSize: 20, color: Colors.black),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
