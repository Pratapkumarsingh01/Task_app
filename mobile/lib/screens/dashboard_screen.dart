import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/summary_card.dart';
import '../widgets/offline_banner.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/themed_primary_button.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isOnline = true;
  bool _isSyncing = false;
  int _pendingSyncCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      appBar: const CustomAppBar(
        title: 'Dashboard',
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Offline Banner
          OfflineBanner(
            isOnline: _isOnline,
            isSyncing: _isSyncing,
            pendingSyncCount: _pendingSyncCount,
          ),
          
          // Dashboard Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppTheme.spacing4),
              child: Column(
                children: [
                  // Summary Cards Row
                  Row(
                    children: [
                      Expanded(
                        child: SummaryCard(
                          title: 'My Tasks',
                          value: '12',
                          icon: Icons.assignment,
                          onTap: () {},
                          isAnimated: true,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacing4),
                      Expanded(
                        child: SummaryCard(
                          title: 'Pending',
                          value: '5',
                          icon: Icons.pending_actions,
                          iconColor: AppTheme.warningYellow,
                          onTap: () {},
                          isAnimated: true,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppTheme.spacing6),
                  
                  Row(
                    children: [
                      Expanded(
                        child: SummaryCard(
                          title: 'Completed Today',
                          value: '8',
                          icon: Icons.check_circle,
                          iconColor: AppTheme.successGreen,
                          onTap: () {},
                          isAnimated: true,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacing4),
                      Expanded(
                        child: SummaryCard(
                          title: 'Overdue',
                          value: '3',
                          icon: Icons.warning,
                          iconColor: AppTheme.accentRed,
                          subtitle: 'Requires attention',
                          onTap: () {},
                          isAnimated: true,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppTheme.spacing6),
                  
                  // Quick Actions Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppTheme.spacing4),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceCard,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quick Actions',
                          style: const TextStyle(
                            color: AppTheme.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppTheme.fontFamily,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacing4),
                        
                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ThemedPrimaryButton(
                                text: 'Create Task',
                                icon: const Icon(Icons.add, size: 18),
                                onPressed: () {},
                                fullWidth: true,
                              ),
                            ),
                            const SizedBox(width: AppTheme.spacing4),
                            Expanded(
                              child: ThemedPrimaryButton(
                                text: 'View All Tasks',
                                onPressed: () {},
                                fullWidth: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppTheme.spacing6),
                  
                  // Recent Activity Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppTheme.spacing4),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceCard,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Activity',
                          style: const TextStyle(
                            color: AppTheme.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppTheme.fontFamily,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacing4),
                        
                        // Activity List (placeholder)
                        ...List.generate(
                          3,
                          (index) => Container(
                            margin: const EdgeInsets.only(bottom: AppTheme.spacing3),
                            padding: const EdgeInsets.all(AppTheme.spacing4),
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceElevated,
                              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryPurple.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                                  ),
                                  child: Icon(
                                    _getActivityIcon(index),
                                    size: 20,
                                    color: AppTheme.primaryPurple,
                                  ),
                                ),
                                const SizedBox(width: AppTheme.spacing3),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getActivityTitle(index),
                                        style: const TextStyle(
                                          color: AppTheme.primaryText,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppTheme.fontFamily,
                                        ),
                                      ),
                                      const SizedBox(height: AppTheme.spacing1),
                                      Text(
                                        _getActivityDescription(index),
                                        style: const TextStyle(
                                          color: AppTheme.secondaryText,
                                          fontSize: 12,
                                          fontFamily: AppTheme.fontFamily,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  _getActivityTime(index),
                                  style: const TextStyle(
                                    color: AppTheme.secondaryText,
                                    fontSize: 11,
                                    fontFamily: AppTheme.fontFamily,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getActivityIcon(int index) {
    switch (index % 3) {
      case 0:
        return Icons.check_circle;
      case 1:
        return Icons.edit;
      case 2:
        return Icons.person_add;
      default:
        return Icons.info;
    }
  }

  String _getActivityTitle(int index) {
    switch (index % 3) {
      case 0:
        return 'Task Completed';
      case 1:
        return 'Task Updated';
      case 2:
        return 'New User Added';
      default:
        return 'System Activity';
    }
  }

  String _getActivityDescription(int index) {
    switch (index % 3) {
      case 0:
        return 'Clean kitchen counters';
      case 1:
        return 'Updated inventory task priority';
      case 2:
        return 'Added new staff member';
      default:
        return 'Regular system maintenance';
    }
  }

  String _getActivityTime(int index) {
    final now = DateTime.now();
    final times = [
      '2 min ago',
      '15 min ago',
      '1 hour ago',
    ];
    return times[index % times.length];
  }
}