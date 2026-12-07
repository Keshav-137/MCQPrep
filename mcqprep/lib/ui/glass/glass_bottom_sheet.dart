import 'package:flutter/material.dart';

import 'glass_container.dart';

class GlassBottomSheet extends StatelessWidget {
  const GlassBottomSheet({
    required this.child,
    this.title,
    super.key,
  });

  final Widget child;
  final String? title;

  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
    bool isScrollControlled = false,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: isScrollControlled,
      useSafeArea: true,
      builder: (context) => GlassBottomSheet(title: title, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: GlassContainer(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
        radius: 30,
        blur: 28,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            if (title != null) ...[
              const SizedBox(height: 18),
              Text(title!, style: Theme.of(context).textTheme.titleLarge),
            ],
            const SizedBox(height: 18),
            child,
          ],
        ),
      ),
    );
  }
}
