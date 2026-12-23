import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';

/// Custom vector-style FirstSpark emblem combining a medical shield,
/// cross, and bright spark accent.
class FirstSparkLogo extends StatelessWidget {
  const FirstSparkLogo({
    super.key,
    this.size = 72,
    this.lightBackground = false,
  });

  final double size;
  final bool lightBackground;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _FirstSparkLogoPainter(lightBackground: lightBackground),
      ),
    );
  }
}

class _FirstSparkLogoPainter extends CustomPainter {
  _FirstSparkLogoPainter({required this.lightBackground});

  final bool lightBackground;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Outer rounded shield
    final shieldPath = Path()
      ..moveTo(w * 0.5, h * 0.05)
      ..cubicTo(w * 0.78, h * 0.05, w * 0.90, h * 0.14, w * 0.90, h * 0.30)
      ..lineTo(w * 0.90, h * 0.52)
      ..cubicTo(w * 0.90, h * 0.74, w * 0.69, h * 0.89, w * 0.50, h * 0.95)
      ..cubicTo(w * 0.31, h * 0.89, w * 0.10, h * 0.74, w * 0.10, h * 0.52)
      ..lineTo(w * 0.10, h * 0.30)
      ..cubicTo(w * 0.10, h * 0.14, w * 0.22, h * 0.05, w * 0.5, h * 0.05)
      ..close();

    final shieldPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: lightBackground
            ? [AppColors.navyBlue, AppColors.medicalBlue]
            : [AppColors.medicalBlue, AppColors.navyBlue],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(shieldPath, shieldPaint);

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.035
      ..color = Colors.white.withValues(alpha: 0.25);
    canvas.drawPath(shieldPath, borderPaint);

    // Crisp white medical cross
    final crossPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.fill;

    final armThickness = w * 0.16;
    final armLength = w * 0.44;
    final cx = w * 0.50;
    final cy = h * 0.52;

    final verticalArm = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: armThickness,
        height: armLength,
      ),
      Radius.circular(w * 0.045),
    );
    final horizontalArm = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, cy),
        width: armLength,
        height: armThickness,
      ),
      Radius.circular(w * 0.045),
    );

    canvas.drawRRect(verticalArm, crossPaint);
    canvas.drawRRect(horizontalArm, crossPaint);

    // Emergency red spark star at top-right of the cross
    final sparkCenter = Offset(w * 0.72, h * 0.27);
    final rOuter = w * 0.125;
    final rInner = w * 0.042;
    final sparkPath = Path()
      ..moveTo(sparkCenter.dx, sparkCenter.dy - rOuter)
      ..lineTo(sparkCenter.dx + rInner, sparkCenter.dy - rInner)
      ..lineTo(sparkCenter.dx + rOuter, sparkCenter.dy)
      ..lineTo(sparkCenter.dx + rInner, sparkCenter.dy + rInner)
      ..lineTo(sparkCenter.dx, sparkCenter.dy + rOuter)
      ..lineTo(sparkCenter.dx - rInner, sparkCenter.dy + rInner)
      ..lineTo(sparkCenter.dx - rOuter, sparkCenter.dy)
      ..lineTo(sparkCenter.dx - rInner, sparkCenter.dy - rInner)
      ..close();

    final sparkBgPaint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(sparkCenter, rOuter * 1.05, sparkBgPaint);

    final sparkPaint = Paint()
      ..color = AppColors.emergencyRed
      ..style = PaintingStyle.fill;
    canvas.drawPath(sparkPath, sparkPaint);
  }

  @override
  bool shouldRepaint(covariant _FirstSparkLogoPainter oldDelegate) {
    return oldDelegate.lightBackground != lightBackground;
  }
}
