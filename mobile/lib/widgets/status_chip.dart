import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum TaskStatus {
  pending,
  inProgress,
  completed,
  cancelled,
}

class StatusChip extends StatelessWidget {
  final TaskStatus status;
  final bool showIcon;

  const StatusChip({
    super.key,
    required this.status,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    String label;
    IconData? icon;

    switch (status) {
      case TaskStatus.completed:
        backgroundColor = AppTheme.successGreen.withOpacity(0.1);
        textColor = AppTheme.successGreen;
        label = 'Completed';
        icon = Icons.check_circle;
        break;
      case TaskStatus.inProgress:
        backgroundColor = AppTheme.primaryPurple.withOpacity(0.1);
        textColor = AppTheme.primaryPurple;
        label = 'In Progress';
        icon = Icons.play_circle;
        break;
      case TaskStatus.pending:
        backgroundColor = AppTheme.surfaceElevated;
        textColor = AppTheme.secondaryText;
        label = 'Pending';
        icon = Icons.schedule;
        break;
      case TaskStatus.cancelled:
        backgroundColor = AppTheme.accentRed.withOpacity(0.1);
        textColor = AppTheme.accentRed;
        label = 'Cancelled';
        icon = Icons.cancel;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacing3,
        vertical: AppTheme.spacing2,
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
          if (showIcon && icon != null) ...[
            Icon(
              icon,
              size: 16,
              color: textColor,
            ),
            const SizedBox(width: AppTheme.spacing2),
          ],
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
