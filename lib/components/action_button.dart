import 'package:flutter/material.dart';

import '../constants/colors.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isPrimary;

  const ActionButton({super.key,
    required this.icon,
    required this.label,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isPrimary ? kColorPrimary : kColorBackground,
            shape: BoxShape.circle,
            boxShadow: isPrimary
                ? [
              BoxShadow(
                color: kColorPrimary.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ]
                : [],
          ),
          child: Icon(
            icon,
            color: isPrimary ? Colors.white : kColorSecondary,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: kColorSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}