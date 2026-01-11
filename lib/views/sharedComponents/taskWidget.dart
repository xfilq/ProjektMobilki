import 'package:flutter/material.dart';

import 'package:untitled4/utils/myColors.dart';

enum ActionPillOption { view, edit, delete }

class TaskWidget extends StatelessWidget {
  const TaskWidget({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.accent,

    required this.finished,
    required this.onToggleFinished,

    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color accent;

  final bool finished;
  final VoidCallback onToggleFinished;

  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final Color doneBg = const Color(0xFFE9FBEA);
    final Color bg = finished ? doneBg : MyColors.containerColor;

    final Color doneAccent = const Color(0xFFBFF2C5);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: finished ? const Color(0x3348C774) : const Color(0x1A9747FF),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 16,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: finished ? doneAccent : accent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: MyColors.primaryText),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: MyColors.primaryText,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      height: 1.0,
                      decoration: finished ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.55),
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),

            _FinishTogglePill(
              finished: finished,
              onTap: onToggleFinished,
            ),

            const SizedBox(width: 10),

            _ActionPill(
              tooltip: 'More',
              onView: onView,
              onEdit: onEdit,
              onDelete: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _FinishTogglePill extends StatelessWidget {
  const _FinishTogglePill({
    required this.finished,
    required this.onTap,
  });

  final bool finished;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color bg = finished ? const Color(0xFFFFEAEA) : const Color(0xFFF7F2FF);
    final Color iconColor = finished ? Colors.red : const Color(0xFF471AA0);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          finished ? Icons.close : Icons.check,
          size: 18,
          color: iconColor,
        ),
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({
    required this.onView,
    required this.onEdit,
    required this.onDelete,
    this.tooltip,
  });

  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<ActionPillOption>(
      tooltip: tooltip ?? '',
      splashRadius: 18,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      onSelected: (value) {
        switch (value) {
          case ActionPillOption.view:
            onView();
            break;
          case ActionPillOption.edit:
            onEdit();
            break;
          case ActionPillOption.delete:
            onDelete();
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem<ActionPillOption>(
          value: ActionPillOption.view,
          child: _ActionPillMenuRow(
            icon: Icons.visibility_outlined,
            text: 'View',
          ),
        ),
        const PopupMenuItem<ActionPillOption>(
          value: ActionPillOption.edit,
          child: _ActionPillMenuRow(
            icon: Icons.edit_outlined,
            text: 'Edit',
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem<ActionPillOption>(
          value: ActionPillOption.delete,
          child: _ActionPillMenuRow(
            icon: Icons.delete_outline,
            text: 'Delete',
            danger: true,
          ),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F2FF),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.more_horiz,
          size: 18,
          color: MyColors.primaryText,
        ),
      ),
    );
  }
}

class _ActionPillMenuRow extends StatelessWidget {
  const _ActionPillMenuRow({
    required this.icon,
    required this.text,
    this.danger = false,
  });

  final IconData icon;
  final String text;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? Colors.red : MyColors.primaryText;

    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: 13,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}