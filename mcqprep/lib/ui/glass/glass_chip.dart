import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass_container.dart';

class GlassChip extends StatelessWidget {
  const GlassChip({
    required this.label,
    required this.selected,
    this.onSelected,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GlassContainer(
        onTap: onSelected == null ? null : () => onSelected!(!selected),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        radius: 30,
        blur: 14,
        opacity: selected ? 1.2 : 0.62,
        tintColor: selected ? QuizGlassColors.violet : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 15),
              const SizedBox(width: 6),
            ],
            Text(label, style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
      ),
    );
  }
}
