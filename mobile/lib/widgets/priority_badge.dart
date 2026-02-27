import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum TaskPriority {
  low,
  medium,
  high,
  urgent,
}

class PriorityBadge extends StatelessWidget {
  final TaskPriority priority;
  final bool showLabel;

  const PriorityBadge({
    super.key,
    required this.priority,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    String label;
    IconData icon;

    switch (priority) {
      case TaskPriority.urgent:
        backgroundColor = AppTheme.accentRed.withOpacity(0.1);
        textColor = AppTheme.accentRed;
        label = 'Urgent';
        icon = Icons.priority_high;
        break;
      case TaskPriority.high:
        backgroundColor = AppTheme.primaryPurple.withOpacity(0.1);
        textColor = AppTheme.primaryPurple;
        label = 'High';
        icon = Icons.keyboard_arrow_up;
        break;
      case TaskPriority.medium:
        backgroundColor = AppTheme.warningYellow.withOpacity(0.1);
        textColor = AppTheme.warningYellow;
        label = 'Medium';
        icon = Icons.remove;
        break;
      case TaskPriority.low:
        backgroundColor = AppTheme.successGreen.withOpacity(0.1);
        textColor = AppTheme.successGreen;
        label = 'Low';
        icon = Icons.keyboard_arrow_down;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacing2,
        vertical: AppTheme.spacing1,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        border: Border.all(
          color: textColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: textColor,
          ),
          if (showLabel) ...[
            const SizedBox(width: AppTheme.spacing1),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
