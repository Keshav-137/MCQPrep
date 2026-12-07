import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'glass_container.dart';

enum GlassOptionState { idle, selected, correct, wrong, disabled }

class GlassOptionTile extends StatelessWidget {
  const GlassOptionTile({
    required this.label,
    required this.text,
    required this.state,
    this.onTap,
    super.key,
  });

  final String label;
  final String text;
  final GlassOptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      GlassOptionState.correct => QuizGlassColors.green,
      GlassOptionState.wrong => QuizGlassColors.red,
      GlassOptionState.selected => QuizGlassColors.cyan,
      GlassOptionState.idle || GlassOptionState.disabled => Colors.white,
    };
    final icon = switch (state) {
      GlassOptionState.correct => Icons.check_circle_rounded,
      GlassOptionState.wrong => Icons.cancel_rounded,
      GlassOptionState.selected => Icons.radio_button_checked_rounded,
      GlassOptionState.idle || GlassOptionState.disabled =>
        Icons.radio_button_unchecked_rounded,
    };
    final isDisabled = state == GlassOptionState.disabled;

    return Semantics(
      button: true,
      enabled: !isDisabled && onTap != null,
      label: '$label. $text',
      selected: state == GlassOptionState.selected,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: isDisabled ? 0.52 : 1,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 150),
          scale: state == GlassOptionState.selected ? 1.015 : 1,
          child: GlassContainer(
            onTap: isDisabled ? null : onTap,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
            radius: 18,
            blur: 16,
            opacity: state == GlassOptionState.idle ? 0.7 : 1.1,
            tintColor: color,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: color,
                      ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
