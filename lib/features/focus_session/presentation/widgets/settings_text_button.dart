import 'package:flutter/material.dart';

class SettingsTextButton extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? widget;
  final VoidCallback? onPressed;

  const SettingsTextButton({
    super.key,
    required this.label,
    this.value,
    this.widget,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          Row(
            children: [
              if (widget != null) widget!,
              if (widget == null && value != null)
                Text(value!, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 5),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
