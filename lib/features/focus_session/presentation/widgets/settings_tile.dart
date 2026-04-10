import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  final String label;
  final Widget value;
  final VoidCallback onTap;
  final Color? labelColor;

  const SettingsTile({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 18,
                  color: labelColor ?? Colors.black,
                ),
              ),
              InkWell(
                onTap: onTap,
                child: Row(
                  children: [
                    value,
                    const SizedBox(width: 5),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
