import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Original vector SnakeSafe emblem: forest-green shield, stylized S-curve
/// snake silhouette in soft white, and an amber safety diamond accent.
class SnakeSafeLogo extends StatelessWidget {
  const SnakeSafeLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _SnakeSafeLogoPainter()),
    );
  }
}

class _SnakeSafeLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Outer shield path
    final shield = Path()
      ..moveTo(w * 0.5, h * 0.04)
      ..lineTo(w * 0.90, h * 0.20)
      ..quadraticBezierTo(w * 0.90, h * 0.68, w * 0.5, h * 0.96)
      ..quadraticBezierTo(w * 0.10, h * 0.68, w * 0.10, h * 0.20)
      ..close();

    final shieldPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppTheme.forestGreenLight, AppTheme.forestGreen],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(shield, shieldPaint);

    // Subtle amber border
    final borderPaint = Paint()
      ..color = AppTheme.amberBright.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.032;
    canvas.drawPath(shield, borderPaint);

    // Stylized S-curve snake body
    final snakePath = Path()
      ..moveTo(w * 0.60, h * 0.29)
      ..cubicTo(w * 0.34, h * 0.26, w * 0.30, h * 0.46, w * 0.52, h * 0.50)
      ..cubicTo(w * 0.72, h * 0.54, w * 0.68, h * 0.74, w * 0.42, h * 0.74);

    final snakePaint = Paint()
      ..color = AppTheme.softWhite
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.085
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(snakePath, snakePaint);

    // Snake head accent
    final headPaint = Paint()..color = AppTheme.amberBright;
    canvas.drawCircle(Offset(w * 0.61, h * 0.29), w * 0.055, headPaint);

    // Small eye dot
    final eyePaint = Paint()..color = AppTheme.forestGreen;
    canvas.drawCircle(Offset(w * 0.625, h * 0.285), w * 0.016, eyePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
