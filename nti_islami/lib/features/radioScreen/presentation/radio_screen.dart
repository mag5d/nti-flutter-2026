import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/features/radioScreen/data/radio_model.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0; // 0 = Radio, 1 = Reciters
  String? _playingName;
  final Set<String> _favorites = {};
  final Set<String> _muted = {};

  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void _togglePlay(String name) {
    setState(() {
      if (_playingName == name) {
        _playingName = null;
        _waveController.stop();
      } else {
        _playingName = name;
        _waveController.repeat();
      }
    });
  }

  void _toggleFavorite(String name) {
    setState(() {
      if (_favorites.contains(name)) {
        _favorites.remove(name);
      } else {
        _favorites.add(name);
      }
    });
  }

  void _toggleMute(String name) {
    setState(() {
      if (_muted.contains(name)) {
        _muted.remove(name);
      } else {
        _muted.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _selectedTab == 0
        ? RadioItemModel.radioStations
        : RadioItemModel.reciters;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          // Segmented Toggle (Radio / Reciters)
          Container(
            height: 44.h,
            decoration: BoxDecoration(
              color: const Color(0xff202020).withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                _buildSegmentTab(label: 'Radio', index: 0),
                _buildSegmentTab(label: 'Reciters', index: 1),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(bottom: 18.h),
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: 14.h),
              itemBuilder: (context, index) {
                final item = items[index];
                final isPlaying = _playingName == item.name;
                final isFavorite = _favorites.contains(item.name);
                final isMuted = _muted.contains(item.name);

                return _RadioCard(
                  title: item.name,
                  isPlaying: isPlaying,
                  isFavorite: isFavorite,
                  isMuted: isMuted,
                  waveAnimation: _waveController,
                  onPlayTap: () => _togglePlay(item.name),
                  onFavoriteTap: () => _toggleFavorite(item.name),
                  onMuteTap: () => _toggleMute(item.name),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentTab({required String label, required int index}) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(12.r),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: AppFonts.s16,
              fontFamily: AppFonts.fontFamily,
              fontWeight: AppFonts.w700,
              color: isSelected
                  ? const Color(0xff202020)
                  : AppColors.whiteColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _RadioCard extends StatelessWidget {
  final String title;
  final bool isPlaying;
  final bool isFavorite;
  final bool isMuted;
  final Animation<double> waveAnimation;
  final VoidCallback onPlayTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onMuteTap;

  const _RadioCard({
    required this.title,
    required this.isPlaying,
    required this.isFavorite,
    required this.isMuted,
    required this.waveAnimation,
    required this.onPlayTap,
    required this.onFavoriteTap,
    required this.onMuteTap,
  });

  @override
  Widget build(BuildContext context) {
    const darkInk = Color(0xff202020);

    return Container(
      height: 133.h,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Bottom Mosque silhouette (idle) or Soundwave (playing)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 68.h,
            child: isPlaying
                ? AnimatedBuilder(
                    animation: waveAnimation,
                    builder: (context, _) {
                      return CustomPaint(
                        painter: _SoundWavePainter(
                          phase: waveAnimation.value * 2 * math.pi,
                          color: darkInk.withValues(alpha: isMuted ? 0.18 : 0.36),
                        ),
                      );
                    },
                  )
                : Opacity(
                    opacity: 0.25,
                    child: ColorFiltered(
                      colorFilter:
                          const ColorFilter.mode(darkInk, BlendMode.srcIn),
                      child: Image.asset(
                        AppConstants.mosque02,
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                        alignment: Alignment.bottomCenter,
                      ),
                    ),
                  ),
          ),
          // Title & Controls
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.radioScreenText,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: onFavoriteTap,
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: darkInk,
                        size: 26.w,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    IconButton(
                      onPressed: onPlayTap,
                      icon: Icon(
                        isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: darkInk,
                        size: 36.w,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    IconButton(
                      onPressed: onMuteTap,
                      icon: Icon(
                        isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                        color: darkInk,
                        size: 26.w,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SoundWavePainter extends CustomPainter {
  final double phase;
  final Color color;

  const _SoundWavePainter({
    required this.phase,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    const barCount = 46;
    final spacing = size.width / (barCount - 1);
    final midY = size.height * 0.56;

    for (int i = 0; i < barCount; i++) {
      final x = i * spacing;
      final normalized = i / barCount;
      final envelope = (0.35 + 0.65 * math.sin(normalized * math.pi).abs());
      final wave = (math.sin(i * 0.65 + phase).abs() * 0.65) +
          (math.cos(i * 0.32 - phase * 0.8).abs() * 0.35);
      final halfHeight = (size.height * 0.40) * envelope * wave.clamp(0.14, 1.0);

      canvas.drawLine(
        Offset(x, midY - halfHeight),
        Offset(x, midY + halfHeight),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SoundWavePainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.color != color;
  }
}
