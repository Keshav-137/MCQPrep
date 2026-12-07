import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass_container.dart';

class GlassButton extends StatelessWidget {
  const GlassButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.expand = false,
    this.emphasized = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expand;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final button = GlassContainer(
      onTap: onPressed,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
      radius: 16,
      blur: 16,
      opacity: emphasized ? 1.25 : 0.78,
      tintColor: emphasized ? QuizGlassColors.violet : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: QuizGlassColors.text),
            const SizedBox(width: 8),
          ],
          Text(label, style: Theme.of(context).textTheme.labelLarge),
        ],
      ),
    );

    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label,
      child: Opacity(
        opacity: onPressed == null ? 0.48 : 1,
        child: expand
            ? SizedBox(width: double.infinity, child: Center(child: button))
            : button,
      ),
    );
  }
}
