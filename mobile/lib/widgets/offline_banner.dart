import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OfflineBanner extends StatefulWidget {
  final bool isOnline;
  final bool isSyncing;
  final int pendingSyncCount;

  const OfflineBanner({
    super.key,
    required this.isOnline,
    this.isSyncing = false,
    this.pendingSyncCount = 0,
  });

  @override
  State<OfflineBanner> createState() => _OfflineBannerState();
}

class _OfflineBannerState extends State<OfflineBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: -1.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    if (!widget.isOnline) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(OfflineBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.isOnline != oldWidget.isOnline) {
      if (widget.isOnline) {
        _animationController.reverse();
      } else {
        _animationController.forward();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isOnline && !widget.isSyncing) {
      return const SizedBox.shrink();
    }

    return SlideTransition(
      position: _slideAnimation as Animation<Offset>,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.spacing4,
            vertical: AppTheme.spacing3,
          ),
          decoration: BoxDecoration(
            color: widget.isOnline && widget.isSyncing
                ? AppTheme.primaryPurple.withOpacity(0.1)
                : AppTheme.warningYellow.withOpacity(0.1),
            border: Border(
              bottom: BorderSide(
                color: widget.isOnline && widget.isSyncing
                    ? AppTheme.primaryPurple.withOpacity(0.3)
                    : AppTheme.warningYellow.withOpacity(0.3),
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              // Icon
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: widget.isSyncing
                    ? SizedBox(
                        key: const ValueKey('syncing'),
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            widget.isOnline ? AppTheme.primaryPurple : AppTheme.warningYellow,
                          ),
                        ),
                      )
                    : Icon(
                        key: const ValueKey('offline'),
                        widget.isOnline ? Icons.cloud_done : Icons.cloud_off,
                        size: 20,
                        color: widget.isOnline ? AppTheme.primaryPurple : AppTheme.warningYellow,
                      ),
              ),
              
              const SizedBox(width: AppTheme.spacing3),
              
              // Message
              Expanded(
                child: Text(
                  _getMessage(),
                  style: TextStyle(
                    color: widget.isOnline ? AppTheme.primaryPurple : AppTheme.warningYellow,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ),
              
              // Pending count
              if (widget.pendingSyncCount > 0) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacing2,
                    vertical: AppTheme.spacing1,
                  ),
                  decoration: BoxDecoration(
                    color: (widget.isOnline ? AppTheme.primaryPurple : AppTheme.warningYellow)
                        .withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                  ),
                  child: Text(
                    '${widget.pendingSyncCount}',
                    style: TextStyle(
                      color: widget.isOnline ? AppTheme.primaryPurple : AppTheme.warningYellow,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _getMessage() {
    if (widget.isSyncing) {
      return 'Syncing changes...';
    } else if (!widget.isOnline) {
      return 'You\'re currently offline. Changes will sync when connection is restored.';
    } else {
      return 'Connection restored. All changes synced.';
    }
  }
}
