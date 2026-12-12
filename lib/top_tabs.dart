import 'package:flutter/material.dart';

class TopTabs extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const TopTabs({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _tab('المجلات', 0),
        const SizedBox(width: 3),
        _tab('الأخبار', 1),
      ],
    );
  }

  Widget _tab(String text, int index) {
    return Expanded(
      child: Material(
        color: selected == index
            ? const Color(0xFFA03CD8)
            : const Color(0xFFA03CD8),
        child: InkWell(
          onTap: () => onChanged(index),
          child: SizedBox(
            height: 52,
            child: Center(
              child: Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
