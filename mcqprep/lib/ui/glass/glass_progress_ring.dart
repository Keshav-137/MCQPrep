import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GlassProgressRing extends StatelessWidget {
  const GlassProgressRing({
    required this.progress,
    this.size = 82,
    this.strokeWidth = 7,
    this.color = QuizGlassColors.cyan,
    this.label,
    super.key,
  });

  final double progress;
  final double size;
  final double strokeWidth;
  final Color color;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final safeProgress = progress.clamp(0.0, 1.0);
    return Semantics(
      label: label ?? '${(safeProgress * 100).round()} percent complete',
      child: SizedBox.square(
        dimension: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: safeProgress),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) => Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: strokeWidth,
                  strokeCap: StrokeCap.round,
                  backgroundColor: Colors.white.withValues(alpha: 0.14),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              child!,
            ],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${(safeProgress * 100).round()}%',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: math.min(size * 0.23, 20),
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
