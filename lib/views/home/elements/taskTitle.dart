import 'package:flutter/material.dart';
import 'package:untitled4/utils/myColors.dart';

class TaskTitle extends StatelessWidget {
  const TaskTitle({
    required this.icon,
    required this.label,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final double tileWidth = (MediaQuery.sizeOf(context).width - (24 * 2) - 14) / 2;

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: tileWidth,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: MyColors.containerColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x1A9747FF), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 16,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Icon(icon, color: MyColors.primaryText, size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: MyColors.primaryText,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  height: 1.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}