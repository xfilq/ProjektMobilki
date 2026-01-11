import 'package:flutter/material.dart';
import 'package:untitled4/utils/myColors.dart';

class TopIconButton extends StatelessWidget {
  const TopIconButton({
    required this.icon,
    required this.onTap,
    this.showDot = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: MyColors.containerColor,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.10),
                  blurRadius: 14,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(color: const Color(0x1A9747FF), width: 1),
            ),
            child: Icon(icon, color: MyColors.primaryText),
          ),
        ),
        if (showDot)
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFFF4D4D),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}