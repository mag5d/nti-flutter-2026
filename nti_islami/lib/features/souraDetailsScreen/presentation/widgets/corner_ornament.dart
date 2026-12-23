import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_colors.dart';

class CornerOrnament extends StatelessWidget {
  final bool flipHorizontal;
  final Color? color;
  final double size;

  const CornerOrnament({
    super.key,
    this.flipHorizontal = false,
    this.color,
    this.size = 82,
  });

  @override
  Widget build(BuildContext context) {
    Widget art = SizedBox(
      width: size.w,
      height: size.w,
      child: CustomPaint(
        painter: _CornerOrnamentPainter(
          color: color ?? AppColors.primaryColor,
        ),
      ),
    );

    if (flipHorizontal) {
      art = Transform.flip(flipX: true, child: art);
    }
    return art;
  }
}

class _CornerOrnamentPainter extends CustomPainter {
  final Color color;

  const _CornerOrnamentPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 100;
    final sy = size.height / 100;

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final thinStroke = Paint()
      ..color = color.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * sx
      ..strokeCap = StrokeCap.round;

    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Outer corner frame curves
    final outer = Path()
      ..moveTo(4 * sx, 4 * sy)
      ..lineTo(86 * sx, 4 * sy)
      ..moveTo(4 * sx, 4 * sy)
      ..lineTo(4 * sx, 86 * sy);
    canvas.drawPath(outer, stroke);

    // Inner parallel frame
    final inner = Path()
      ..moveTo(11 * sx, 11 * sy)
      ..lineTo(64 * sx, 11 * sy)
      ..moveTo(11 * sx, 11 * sy)
      ..lineTo(11 * sx, 64 * sy);
    canvas.drawPath(inner, thinStroke);

    // Corner medallion diamond
    final diamond = Path()
      ..moveTo(22 * sx, 12 * sy)
      ..quadraticBezierTo(30 * sx, 22 * sy, 36 * sx, 22 * sy)
      ..quadraticBezierTo(26 * sx, 26 * sy, 22 * sx, 36 * sy)
      ..quadraticBezierTo(22 * sx, 26 * sy, 12 * sx, 22 * sy)
      ..quadraticBezierTo(22 * sx, 22 * sy, 22 * sx, 12 * sy)
      ..close();
    canvas.drawPath(diamond, stroke);

    // Diagonal scroll plume
    final scroll = Path()
      ..moveTo(14 * sx, 14 * sy)
      ..cubicTo(28 * sx, 24 * sy, 42 * sx, 18 * sy, 48 * sx, 28 * sy)
      ..cubicTo(52 * sx, 36 * sy, 40 * sx, 46 * sy, 32 * sx, 42 * sy);
    canvas.drawPath(scroll, stroke);

    final scrollMirror = Path()
      ..moveTo(14 * sx, 14 * sy)
      ..cubicTo(24 * sx, 28 * sy, 18 * sx, 42 * sy, 28 * sx, 48 * sy)
      ..cubicTo(36 * sx, 52 * sy, 46 * sx, 40 * sy, 42 * sx, 32 * sy);
    canvas.drawPath(scrollMirror, stroke);

    // Top arabesque flourish
    final topFlourish = Path()
      ..moveTo(32 * sx, 11 * sy)
      ..cubicTo(42 * sx, 2 * sy, 58 * sx, 22 * sy, 74 * sx, 10 * sy)
      ..quadraticBezierTo(82 * sx, 4 * sy, 90 * sx, 10 * sy)
      ..quadraticBezierTo(78 * sx, 18 * sy, 62 * sx, 16 * sy);
    canvas.drawPath(topFlourish, thinStroke);

    // Left arabesque flourish
    final leftFlourish = Path()
      ..moveTo(11 * sx, 32 * sy)
      ..cubicTo(2 * sx, 42 * sy, 22 * sx, 58 * sy, 10 * sx, 74 * sy)
      ..quadraticBezierTo(4 * sx, 82 * sy, 10 * sx, 90 * sy)
      ..quadraticBezierTo(18 * sx, 78 * sy, 16 * sx, 62 * sy);
    canvas.drawPath(leftFlourish, thinStroke);

    // Inner petal curl toward center
    final curl = Path()
      ..moveTo(42 * sx, 42 * sy)
      ..cubicTo(56 * sx, 38 * sy, 60 * sx, 56 * sy, 48 * sx, 56 * sy)
      ..cubicTo(56 * sx, 60 * sy, 38 * sx, 56 * sy, 42 * sx, 42 * sy);
    canvas.drawPath(curl, thinStroke);

    // Gold accent dots
    canvas.drawCircle(Offset(22 * sx, 22 * sy), 3.0 * sx, fill);
    canvas.drawCircle(Offset(4 * sx, 90 * sy), 2.5 * sx, fill);
    canvas.drawCircle(Offset(90 * sx, 4 * sy), 2.5 * sx, fill);
    canvas.drawCircle(Offset(54 * sx, 26 * sy), 2.0 * sx, fill);
    canvas.drawCircle(Offset(26 * sx, 54 * sy), 2.0 * sx, fill);
    canvas.drawCircle(Offset(68 * sx, 13 * sy), 1.8 * sx, fill);
    canvas.drawCircle(Offset(13 * sx, 68 * sy), 1.8 * sx, fill);
    canvas.drawCircle(Offset(38 * sx, 38 * sy), 2.2 * sx, fill);
  }

  @override
  bool shouldRepaint(covariant _CornerOrnamentPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
