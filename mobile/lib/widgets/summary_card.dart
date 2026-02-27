import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SummaryCard extends StatefulWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? iconColor;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool isAnimated;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.iconColor,
    this.subtitle,
    this.onTap,
    this.isAnimated = true,
  });

  @override
  State<SummaryCard> createState() => _SummaryCardState();
}

class _SummaryCardState extends State<SummaryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeInOut),
      ),
    );

    if (widget.isAnimated) {
      _animationController.forward();
    } else {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: FadeTransition(
            opacity: _fadeAnimation,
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
                      // Header with icon and title
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(AppTheme.spacing2),
                            decoration: BoxDecoration(
                              color: (widget.iconColor ?? AppTheme.primaryPurple)
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                            ),
                            child: Icon(
                              widget.icon,
                              size: 24,
                              color: widget.iconColor ?? AppTheme.primaryPurple,
                            ),
                          ),
                          const Spacer(),
                          if (widget.onTap != null)
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: AppTheme.secondaryText,
                            ),
                        ],
                      ),
                      
                      const SizedBox(height: AppTheme.spacing4),
                      
                      // Value
                      AnimatedCounter(
                        value: widget.value,
                        duration: const Duration(milliseconds: 800),
                        style: const TextStyle(
                          color: AppTheme.primaryText,
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          fontFamily: AppTheme.fontFamily,
                          height: 1.0,
                        ),
                      ),
                      
                      const SizedBox(height: AppTheme.spacing2),
                      
                      // Title
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: AppTheme.secondaryText,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppTheme.fontFamily,
                        ),
                      ),
                      
                      // Subtitle
                      if (widget.subtitle != null) ...[
                        const SizedBox(height: AppTheme.spacing1),
                        Text(
                          widget.subtitle!,
                          style: const TextStyle(
                            color: AppTheme.secondaryText,
                            fontSize: 12,
                            fontFamily: AppTheme.fontFamily,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AnimatedCounter extends StatefulWidget {
  final String value;
  final Duration duration;
  final TextStyle style;

  const AnimatedCounter({
    super.key,
    required this.value,
    required this.duration,
    required this.style,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _animation;

  @override
  void initState() {
    super.initState();
    
    final targetValue = int.tryParse(widget.value) ?? 0;
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    
    _animation = IntTween(begin: 0, end: targetValue).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Text(
          _animation.value.toString(),
          style: widget.style,
        );
      },
    );
  }
}
