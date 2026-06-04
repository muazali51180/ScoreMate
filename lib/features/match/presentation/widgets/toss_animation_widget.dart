import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';

/// Animated coin flip using CustomPainter.
class TossAnimationWidget extends StatefulWidget {
  const TossAnimationWidget({
    super.key,
    required this.isFlipping,
    required this.resultHeads,
    this.onFlipComplete,
  });

  final bool isFlipping;
  final bool? resultHeads;
  final VoidCallback? onFlipComplete;

  @override
  State<TossAnimationWidget> createState() => _TossAnimationWidgetState();
}

class _TossAnimationWidgetState extends State<TossAnimationWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onFlipComplete?.call();
      }
    });
  }

  @override
  void didUpdateWidget(TossAnimationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFlipping && !oldWidget.isFlipping) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: const Size(120, 120),
          painter: _CoinPainter(
            progress: _controller.value,
            showHeads: widget.resultHeads ?? true,
          ),
        );
      },
    );
  }
}

class _CoinPainter extends CustomPainter {
  _CoinPainter({required this.progress, required this.showHeads});

  final double progress;
  final bool showHeads;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 * 0.9;
    final flip = math.sin(progress * math.pi * 6);
    final scaleX = (flip.abs() * 0.3 + 0.7).clamp(0.2, 1.0);

    canvas.save();
    canvas.translate(center.dx, center.dy - progress * 40 * (1 - progress));
    canvas.scale(scaleX, 1);

    final paint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset.zero, radius, paint);

    final border = Paint()
      ..color = AppColors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawCircle(Offset.zero, radius, border);

    final showingHeads = flip > 0 ? showHeads : !showHeads;
    final text = TextPainter(
      text: TextSpan(
        text: showingHeads ? 'H' : 'T',
        style: const TextStyle(
          color: AppColors.black,
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(
      canvas,
      Offset(-text.width / 2, -text.height / 2),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CoinPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.showHeads != showHeads;
}
