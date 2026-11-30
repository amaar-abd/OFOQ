import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: colors.surface),

        // Navy header with a golden curved edge.
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: screenHeight * 0.40,
          child: CustomPaint(
            painter: _AuthHeaderPainter(
              navyColor: colors.primary,
              goldColor: colors.secondary,
            ),
          ),
        ),

        child,
      ],
    );
  }
}

class _AuthHeaderPainter extends CustomPainter {
  const _AuthHeaderPainter({required this.navyColor, required this.goldColor});

  final Color navyColor;
  final Color goldColor;

  Path _createPath(Size size) {
    return Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.68)
      ..cubicTo(
        size.width * 0.78,
        size.height * 1.04,
        size.width * 0.28,
        size.height * 0.70,
        0,
        size.height * 0.94,
      )
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = _createPath(size);

    // Navy background.
    canvas.drawPath(path, Paint()..color = navyColor);

    // Golden curved accent.
    final goldCurve = Path()
      ..moveTo(size.width, size.height * 0.68)
      ..cubicTo(
        size.width * 0.78,
        size.height * 1.04,
        size.width * 0.28,
        size.height * 0.70,
        0,
        size.height * 0.94,
      );

    canvas.drawPath(
      goldCurve,
      Paint()
        ..color = goldColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _AuthHeaderPainter oldDelegate) {
    return oldDelegate.navyColor != navyColor ||
        oldDelegate.goldColor != goldColor;
  }
}
