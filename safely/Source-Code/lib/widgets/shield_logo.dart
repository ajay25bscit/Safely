import 'package:flutter/material.dart';

import '../utils/constants.dart';

/// SAFELY brand mark: a gradient shield with a white checkmark.
class ShieldLogo extends StatelessWidget {
  const ShieldLogo({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppConstants.appName,
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: _ShieldPainter()),
      ),
    );
  }
}

class _ShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shield = Path()
      ..moveTo(w * 0.50, h * 0.05)
      ..lineTo(w * 0.89, h * 0.18)
      ..lineTo(w * 0.89, h * 0.49)
      ..cubicTo(w * 0.89, h * 0.71, w * 0.73, h * 0.88, w * 0.50, h * 0.96)
      ..cubicTo(w * 0.27, h * 0.88, w * 0.11, h * 0.71, w * 0.11, h * 0.49)
      ..lineTo(w * 0.11, h * 0.18)
      ..close();

    // Subtle shadow under the shield.
    final shadowPaint = Paint()
      ..color = AppConstants.navyDeep.withValues(alpha: 0.22)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.055);
    canvas.drawPath(shield.shift(Offset(0, h * 0.035)), shadowPaint);

    final fill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppConstants.navyDeep, AppConstants.navy, AppConstants.sky],
        stops: [0.0, 0.55, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(shield, fill);

    // Soft glass highlight in the upper-left corner.
    final highlight = Path()
      ..moveTo(w * 0.50, h * 0.10)
      ..lineTo(w * 0.84, h * 0.21)
      ..lineTo(w * 0.84, h * 0.35)
      ..quadraticBezierTo(w * 0.56, h * 0.24, w * 0.18, h * 0.30)
      ..lineTo(w * 0.18, h * 0.21)
      ..close();
    canvas.drawPath(
      highlight,
      Paint()..color = Colors.white.withValues(alpha: 0.11),
    );

    // Inner rim for depth.
    final inner = Path()
      ..moveTo(w * 0.50, h * 0.115)
      ..lineTo(w * 0.825, h * 0.225)
      ..lineTo(w * 0.825, h * 0.49)
      ..cubicTo(w * 0.825, h * 0.67, w * 0.69, h * 0.82, w * 0.50, h * 0.895)
      ..cubicTo(w * 0.31, h * 0.82, w * 0.175, h * 0.67, w * 0.175, h * 0.49)
      ..lineTo(w * 0.175, h * 0.225)
      ..close();
    canvas.drawPath(
      inner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.018
        ..color = Colors.white.withValues(alpha: 0.24),
    );

    // Checkmark.
    final check = Path()
      ..moveTo(w * 0.315, h * 0.52)
      ..lineTo(w * 0.445, h * 0.65)
      ..lineTo(w * 0.705, h * 0.375);
    canvas.drawPath(
      check,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.115
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Shield plus the SAFELY wordmark.
class SafelyWordmark extends StatelessWidget {
  const SafelyWordmark({
    super.key,
    this.fontSize = 28,
    this.onDark = false,
    this.logoSize,
  });

  final double fontSize;
  final bool onDark;
  final double? logoSize;

  @override
  Widget build(BuildContext context) {
    final safeColor = onDark ? Colors.white : AppConstants.navy;
    final lyColor = onDark ? AppConstants.skyLight : AppConstants.sky;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ShieldLogo(size: logoSize ?? fontSize * 1.55),
        SizedBox(width: fontSize * 0.34),
        Text.rich(
          TextSpan(
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: fontSize * 0.035,
              height: 1,
            ),
            children: [
              TextSpan(
                text: 'SAFE',
                style: TextStyle(color: safeColor),
              ),
              TextSpan(
                text: 'LY',
                style: TextStyle(color: lyColor),
              ),
            ],
          ),
          semanticsLabel: AppConstants.appName,
        ),
      ],
    );
  }
}
