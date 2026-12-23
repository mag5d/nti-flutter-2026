import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_fonts.dart';

class SuraNumberBadge extends StatelessWidget {
  final int number;

  const SuraNumberBadge({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    final isThreeDigits = number >= 100;
    return SizedBox(
      width: 52.w,
      height: 52.w,
      child: CustomPaint(
        painter: _IslamicStarPainter(color: AppColors.whiteColor),
        child: Center(
          child: Text(
            '$number',
            style: TextStyle(
              color: AppColors.whiteColor,
              fontFamily: AppFonts.fontFamily,
              fontWeight: AppFonts.w700,
              fontSize: isThreeDigits ? 13.sp : 16.sp,
            ),
          ),
        ),
      ),
    );
  }
}

class _IslamicStarPainter extends CustomPainter {
  final Color color;

  const _IslamicStarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final side = size.shortestSide * 0.68;
    final radius = Radius.circular(side * 0.14);

    final rect1 = Rect.fromCenter(center: center, width: side, height: side);
    final path1 = Path()..addRRect(RRect.fromRectAndRadius(rect1, radius));

    final matrix = Matrix4.identity()
      ..translateByDouble(center.dx, center.dy, 0, 1)
      ..rotateZ(math.pi / 4)
      ..translateByDouble(-center.dx, -center.dy, 0, 1);

    final path2 = path1.transform(matrix.storage);

    final combined = Path.combine(PathOperation.union, path1, path2);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(combined, paint);
  }

  @override
  bool shouldRepaint(covariant _IslamicStarPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
