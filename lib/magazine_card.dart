import 'package:flutter/material.dart';
import 'package:newss_app/magazine.dart';


class MagazineCard extends StatelessWidget {
  final Magazine magazine;
  final VoidCallback? onTap;

  const MagazineCard({super.key, required this.magazine, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(magazine.image, fit: BoxFit.cover),
          PositionedDirectional(
            start: 8, // يمين الكارت في العربي
            bottom: 8,
            child: Container(
              width: MediaQuery.sizeOf(context).width * 0.28,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              color: const Color(0xB38E3CC8),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  magazine.title,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
