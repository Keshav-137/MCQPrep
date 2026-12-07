import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GlassBackground extends StatefulWidget {
  const GlassBackground({required this.child, super.key});

  final Widget child;

  @override
  State<GlassBackground> createState() => _GlassBackgroundState();
}

class _GlassBackgroundState extends State<GlassBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool? _reduceMotion;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 34),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion == reduceMotion) return;

    _reduceMotion = reduceMotion;
    if (reduceMotion) {
      _controller.stop();
    } else {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(
            painter: _GlassBackdropPainter(
              animation: _controller,
              reduceMotion: _reduceMotion ?? false,
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _GlassBackdropPainter extends CustomPainter {
  _GlassBackdropPainter({
    required this.animation,
    required this.reduceMotion,
  }) : super(repaint: animation);

  final Animation<double> animation;
  final bool reduceMotion;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF101A3A),
            QuizGlassColors.canvas,
            Color(0xFF10182C),
          ],
          stops: [0, 0.54, 1],
        ).createShader(bounds),
    );

    final time = reduceMotion ? 0.2 : animation.value;
    final phase = time * math.pi * 2;
    final shortestSide = math.min(size.width, size.height);
    final radius = shortestSide * 0.42;
    canvas.saveLayer(
      bounds,
      Paint()..imageFilter = ImageFilter.blur(sigmaX: 58, sigmaY: 58),
    );

    _drawBlob(
      canvas,
      Offset(size.width * (0.18 + 0.08 * math.sin(phase)), size.height * 0.17),
      radius,
      QuizGlassColors.violet,
    );
    _drawBlob(
      canvas,
      Offset(size.width * 0.91, size.height * (0.39 + 0.1 * math.cos(phase))),
      radius * 0.88,
      const Color(0xFF2868A5),
    );
    _drawBlob(
      canvas,
      Offset(
        size.width * (0.46 + 0.1 * math.cos(phase)),
        size.height * 0.94,
      ),
      radius * 0.9,
      QuizGlassColors.teal,
    );
    _drawBlob(
      canvas,
      Offset(size.width * 0.07, size.height * 0.78),
      radius * 0.7,
      const Color(0xFF593D9E),
    );
    canvas.restore();
  }

  void _drawBlob(Canvas canvas, Offset center, double radius, Color color) {
    final bounds = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [color.withValues(alpha: 0.8), color.withValues(alpha: 0)],
        ).createShader(bounds),
    );
  }

  @override
  bool shouldRepaint(_GlassBackdropPainter oldDelegate) =>
      oldDelegate.reduceMotion != reduceMotion;
}
