import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'priority_badge.dart';
import 'status_chip.dart';

class TaskCard extends StatefulWidget {
  final String id;
  final String title;
  final String? description;
  final TaskPriority priority;
  final TaskStatus status;
  final String? assigneeName;
  final String? assigneeAvatar;
  final DateTime? dueDate;
  final String? category;
  final bool isUnsynced;
  final VoidCallback? onTap;
  final VoidCallback? onComplete;
  final VoidCallback? onEdit;

  const TaskCard({
    super.key,
    required this.id,
    required this.title,
    required this.priority,
    required this.status,
    this.description,
    this.assigneeName,
    this.assigneeAvatar,
    this.dueDate,
    this.category,
    this.isUnsynced = false,
    this.onTap,
    this.onComplete,
    this.onEdit,
  });

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  bool _isDismissible = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleSwipeComplete() {
    if (widget.status != TaskStatus.completed && widget.onComplete != null) {
      _animationController.forward().then((_) {
        widget.onComplete!();
        _animationController.reverse();
      });
    }
  }

  String _formatDueDate(DateTime? dueDate) {
    if (dueDate == null) return '';
    
    final now = DateTime.now();
    final difference = dueDate.difference(now);
    
    if (difference.isNegative) {
      return 'Overdue';
    } else if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Tomorrow';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days';
    } else {
      return '${dueDate.day}/${dueDate.month}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(widget.id),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) => _handleSwipeComplete(),
      background: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacing4,
          vertical: AppTheme.spacing2,
        ),
        decoration: BoxDecoration(
          color: AppTheme.successGreen,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppTheme.spacing4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.check_circle,
              color: AppTheme.primaryText,
              size: 28,
            ),
            SizedBox(height: AppTheme.spacing1),
            Text(
              'Complete',
              style: TextStyle(
                color: AppTheme.primaryText,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ],
        ),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacing4,
          vertical: AppTheme.spacing2,
        ),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacing4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with title and actions
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Unsynced indicator
                    if (widget.isUnsynced) ...[
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(
                          top: AppTheme.spacing1,
                          right: AppTheme.spacing2,
                        ),
                        decoration: const BoxDecoration(
                          color: AppTheme.warningYellow,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                    // Title
                    Expanded(
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                          color: AppTheme.primaryText,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppTheme.fontFamily,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Edit button
                    if (widget.onEdit != null)
                      IconButton(
                        onPressed: widget.onEdit,
                        icon: const Icon(
                          Icons.more_vert,
                          size: 20,
                          color: AppTheme.secondaryText,
                        ),
                        splashRadius: 20,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                  ],
                ),
                
                // Description
                if (widget.description != null && widget.description!.isNotEmpty) ...[
                  const SizedBox(height: AppTheme.spacing2),
                  Text(
                    widget.description!,
                    style: const TextStyle(
                      color: AppTheme.secondaryText,
                      fontSize: 14,
                      fontFamily: AppTheme.fontFamily,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],

                const SizedBox(height: AppTheme.spacing3),

                // Status and Priority badges
                Row(
                  children: [
                    StatusChip(status: widget.status),
                    const SizedBox(width: AppTheme.spacing2),
                    PriorityBadge(priority: widget.priority),
                    const Spacer(),
                    // Due date
                    if (widget.dueDate != null) ...[
                      Icon(
                        Icons.schedule,
                        size: 16,
                        color: _getDueDateColor(widget.dueDate),
                      ),
                      const SizedBox(width: AppTheme.spacing1),
                      Text(
                        _formatDueDate(widget.dueDate),
                        style: TextStyle(
                          color: _getDueDateColor(widget.dueDate),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppTheme.fontFamily,
                        ),
                      ),
                    ],
                  ],
                ),

                // Footer with assignee and category
                if (widget.assigneeName != null || widget.category != null) ...[
                  const SizedBox(height: AppTheme.spacing3),
                  Row(
                    children: [
                      // Assignee
                      if (widget.assigneeName != null) ...[
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: AppTheme.surfaceElevated,
                          backgroundImage: widget.assigneeAvatar != null
                              ? NetworkImage(widget.assigneeAvatar!)
                              : null,
                          child: widget.assigneeAvatar == null
                              ? Text(
                                  widget.assigneeName![0].toUpperCase(),
                                  style: const TextStyle(
                                    color: AppTheme.primaryText,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: AppTheme.spacing2),
                        Text(
                          widget.assigneeName!,
                          style: const TextStyle(
                            color: AppTheme.secondaryText,
                            fontSize: 12,
                            fontFamily: AppTheme.fontFamily,
                          ),
                        ),
                      ],
                      const Spacer(),
                      // Category
                      if (widget.category != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.spacing2,
                            vertical: AppTheme.spacing1,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceElevated,
                            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                          ),
                          child: Text(
                            widget.category!,
                            style: const TextStyle(
                              color: AppTheme.secondaryText,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppTheme.fontFamily,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getDueDateColor(DateTime? dueDate) {
    if (dueDate == null) return AppTheme.secondaryText;
    
    final now = DateTime.now();
    final difference = dueDate.difference(now);
    
    if (difference.isNegative) {
      return AppTheme.accentRed;
    } else if (difference.inDays <= 1) {
      return AppTheme.warningYellow;
    } else {
      return AppTheme.secondaryText;
    }
  }
}
