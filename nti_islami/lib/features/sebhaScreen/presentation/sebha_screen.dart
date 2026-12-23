import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  static const List<String> _azkar = [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
  ];

  static const int _maxCount = 33;

  int _counter = 0;
  int _zekrIndex = 0;
  double _turns = 0;

  void _onTapSebha() {
    setState(() {
      _counter++;
      _turns += 1 / _maxCount;
      if (_counter >= _maxCount) {
        _counter = 0;
        _zekrIndex = (_zekrIndex + 1) % _azkar.length;
      }
    });
  }

  void _onResetSebha() {
    setState(() {
      _counter = 0;
      _zekrIndex = 0;
      _turns = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ringSize = 330.w;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SizedBox(height: 12.h),
          Text(
            'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
            textAlign: TextAlign.center,
            textDirection: TextDirection.rtl,
            style: AppTextStyle.headlineForSebhaScreen.copyWith(
              fontSize: AppFonts.s32,
            ),
          ),
          Expanded(
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _onTapSebha,
                onLongPress: _onResetSebha,
                child: SizedBox(
                  width: ringSize,
                  height: ringSize + 64.h,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      // Golden Sebha Handle/Head on top
                      Positioned(
                        top: 2.h,
                        left: ringSize * 0.48,
                        child: CustomPaint(
                          size: Size(66.w, 84.h),
                          painter: const _SebhaHeadPainter(),
                        ),
                      ),
                      // Rotating bead ring
                      SizedBox(
                        width: ringSize,
                        height: ringSize,
                        child: AnimatedRotation(
                          turns: _turns,
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOut,
                          child: CustomPaint(
                            size: Size(ringSize, ringSize),
                            painter: const _SebhaBeadsPainter(beadCount: 33),
                          ),
                        ),
                      ),
                      // Center Zekr + Counter
                      SizedBox(
                        width: ringSize,
                        height: ringSize,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _azkar[_zekrIndex],
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: AppTextStyle.zekr.copyWith(
                                  fontSize: AppFonts.s32,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                '$_counter',
                                style: AppTextStyle.zekr,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}

class _SebhaBeadsPainter extends CustomPainter {
  final int beadCount;

  const _SebhaBeadsPainter({required this.beadCount});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final beadRadius = size.shortestSide * 0.044;
    final ringRadius = (size.shortestSide / 2) - beadRadius - 4;

    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    for (int i = 0; i < beadCount; i++) {
      final angle = (2 * math.pi * i / beadCount) - (math.pi / 2);
      final beadCenter = Offset(
        center.dx + ringRadius * math.cos(angle),
        center.dy + ringRadius * math.sin(angle),
      );

      // Subtle shadow beneath each bead
      canvas.drawCircle(
        beadCenter.translate(1.5, 2.5),
        beadRadius,
        shadowPaint,
      );

      // 3D golden radial gradient bead
      final beadPaint = Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.32, -0.35),
          radius: 0.9,
          colors: const [
            Color(0xffFFE7A8),
            Color(0xffE2BE7F),
            Color(0xffB98A42),
            Color(0xff7C5720),
          ],
          stops: const [0.0, 0.38, 0.78, 1.0],
        ).createShader(
          Rect.fromCircle(center: beadCenter, radius: beadRadius),
        );

      canvas.drawCircle(beadCenter, beadRadius, beadPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SebhaBeadsPainter oldDelegate) {
    return oldDelegate.beadCount != beadCount;
  }
}

class _SebhaHeadPainter extends CustomPainter {
  const _SebhaHeadPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPath = Path()
      ..moveTo(w * 0.14, h * 0.92)
      ..cubicTo(w * 0.04, h * 0.72, w * 0.24, h * 0.56, w * 0.34, h * 0.42)
      ..cubicTo(w * 0.44, h * 0.28, w * 0.62, h * 0.16, w * 0.72, h * 0.08)
      ..lineTo(w * 0.90, h * 0.22)
      ..cubicTo(w * 0.78, h * 0.34, w * 0.68, h * 0.46, w * 0.60, h * 0.60)
      ..cubicTo(w * 0.52, h * 0.76, w * 0.36, h * 0.95, w * 0.14, h * 0.92)
      ..close();

    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.save();
    canvas.translate(2, 3);
    canvas.drawPath(bodyPath, shadowPaint);
    canvas.restore();

    final fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xffFFE7A8),
          Color(0xffE2BE7F),
          Color(0xff9E7232),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(bodyPath, fillPaint);

    // Tassel grooves
    final groovePaint = Paint()
      ..color = const Color(0xff6B4A1A).withValues(alpha: 0.65)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.72, h * 0.14),
      Offset(w * 0.62, h * 0.26),
      groovePaint,
    );
    canvas.drawLine(
      Offset(w * 0.80, h * 0.20),
      Offset(w * 0.70, h * 0.32),
      groovePaint,
    );

    // Highlight knob at base joining the beads
    final knobCenter = Offset(w * 0.22, h * 0.86);
    final knobPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3),
        colors: const [
          Color(0xffFFF0C2),
          Color(0xffE2BE7F),
          Color(0xff8C6429),
        ],
      ).createShader(Rect.fromCircle(center: knobCenter, radius: w * 0.14));
    canvas.drawCircle(knobCenter, w * 0.11, knobPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
