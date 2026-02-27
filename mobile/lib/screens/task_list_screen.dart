import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/task_card.dart';
import '../widgets/offline_banner.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/themed_primary_button.dart';
import '../widgets/priority_badge.dart';
import '../widgets/status_chip.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isOnline = true;
  bool _isSyncing = false;
  int _pendingSyncCount = 0;
  String _selectedFilter = 'All';
  TaskPriority? _selectedPriority;
  TaskStatus? _selectedStatus;

  final List<String> _filterOptions = ['All', 'My Tasks', 'Assigned', 'Overdue'];
  final List<TaskPriority> _priorityOptions = [
    TaskPriority.urgent,
    TaskPriority.high,
    TaskPriority.medium,
    TaskPriority.low,
  ];
  final List<TaskStatus> _statusOptions = [
    TaskStatus.pending,
    TaskStatus.inProgress,
    TaskStatus.completed,
    TaskStatus.cancelled,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      appBar: CustomAppBar(
        title: 'Tasks',
        actions: [
          IconButton(
            onPressed: _showFilterDialog,
            icon: Icon(
              Icons.filter_list,
              color: AppTheme.primaryText,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.search,
              color: AppTheme.primaryText,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Offline Banner
          OfflineBanner(
            isOnline: _isOnline,
            isSyncing: _isSyncing,
            pendingSyncCount: _pendingSyncCount,
          ),
          
          // Filter Pills
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacing4,
              vertical: AppTheme.spacing3,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ..._filterOptions.map(
                    (filter) => Padding(
                      padding: const EdgeInsets.only(right: AppTheme.spacing2),
                      child: FilterChip(
                        label: Text(filter),
                        selected: _selectedFilter == filter,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = filter;
                          });
                        },
                        backgroundColor: AppTheme.surfaceElevated,
                        selectedColor: AppTheme.primaryPurple.withOpacity(0.2),
                        labelStyle: TextStyle(
                          color: _selectedFilter == filter
                              ? AppTheme.primaryPurple
                              : AppTheme.secondaryText,
                          fontWeight: FontWeight.w500,
                        ),
                        side: BorderSide(
                          color: _selectedFilter == filter
                              ? AppTheme.primaryPurple
                              : AppTheme.borderSubtle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Active Filters Display
          if (_selectedPriority != null || _selectedStatus != null)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacing4),
              padding: const EdgeInsets.all(AppTheme.spacing3),
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                border: Border.all(
                  color: AppTheme.primaryPurple.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.filter_alt,
                    size: 16,
                    color: AppTheme.primaryPurple,
                  ),
                  const SizedBox(width: AppTheme.spacing2),
                  Expanded(
                    child: Text(
                      _getActiveFiltersText(),
                      style: const TextStyle(
                        color: AppTheme.primaryPurple,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _clearFilters,
                    child: Icon(
                      Icons.clear,
                      size: 16,
                      color: AppTheme.primaryPurple,
                    ),
                  ),
                ],
              ),
            ),
          
          // Tab Bar
          Container(
            color: AppTheme.surfaceCard,
            child: TabBar(
              controller: _tabController,
              indicatorColor: AppTheme.primaryPurple,
              labelColor: AppTheme.primaryPurple,
              unselectedLabelColor: AppTheme.secondaryText,
              indicatorWeight: 2,
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFamily: AppTheme.fontFamily,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: AppTheme.fontFamily,
              ),
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Pending'),
                Tab(text: 'In Progress'),
                Tab(text: 'Completed'),
              ],
            ),
          ),
          
          // Task List
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTaskList(_getAllTasks()),
                _buildTaskList(_getPendingTasks()),
                _buildTaskList(_getInProgressTasks()),
                _buildTaskList(_getCompletedTasks()),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: AppTheme.spacing4),
        child: ThemedPrimaryButton(
          text: 'Create Task',
          icon: const Icon(Icons.add, size: 18),
          onPressed: () {},
          fullWidth: false,
        ),
      ),
    );
  }

  Widget _buildTaskList(List<TaskData> tasks) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_alt,
              size: 64,
              color: AppTheme.secondaryText.withOpacity(0.5),
            ),
            const SizedBox(height: AppTheme.spacing4),
            Text(
              'No tasks found',
              style: const TextStyle(
                color: AppTheme.secondaryText,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
            const SizedBox(height: AppTheme.spacing2),
            Text(
              'Create your first task to get started',
              style: const TextStyle(
                color: AppTheme.secondaryText,
                fontSize: 14,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
            const SizedBox(height: AppTheme.spacing4),
            ThemedPrimaryButton(
              text: 'Create Task',
              onPressed: () {},
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: AppTheme.spacing16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskCard(
          id: task.id,
          title: task.title,
          description: task.description,
          priority: task.priority,
          status: task.status,
          assigneeName: task.assigneeName,
          assigneeAvatar: task.assigneeAvatar,
          dueDate: task.dueDate,
          category: task.category,
          isUnsynced: task.isUnsynced,
          onTap: () {},
          onComplete: () {},
          onEdit: () {},
        );
      },
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        title: const Text(
          'Filter Tasks',
          style: TextStyle(
            color: AppTheme.primaryText,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Priority Filter
              const Text(
                'Priority',
                style: TextStyle(
                  color: AppTheme.primaryText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              const SizedBox(height: AppTheme.spacing3),
              Wrap(
                spacing: AppTheme.spacing2,
                runSpacing: AppTheme.spacing2,
                children: _priorityOptions.map(
                  (priority) => FilterChip(
                    label: Text(_getPriorityText(priority)),
                    selected: _selectedPriority == priority,
                    onSelected: (selected) {
                      setState(() {
                        _selectedPriority = selected ? priority : null;
                      });
                    },
                    backgroundColor: AppTheme.surfaceElevated,
                    selectedColor: AppTheme.primaryPurple.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: _selectedPriority == priority
                          ? AppTheme.primaryPurple
                          : AppTheme.secondaryText,
                      fontWeight: FontWeight.w500,
                    ),
                    side: BorderSide(
                      color: _selectedPriority == priority
                          ? AppTheme.primaryPurple
                          : AppTheme.borderSubtle,
                    ),
                  ),
                ).toList(),
              ),
              
              const SizedBox(height: AppTheme.spacing4),
              
              // Status Filter
              const Text(
                'Status',
                style: TextStyle(
                  color: AppTheme.primaryText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              const SizedBox(height: AppTheme.spacing3),
              Wrap(
                spacing: AppTheme.spacing2,
                runSpacing: AppTheme.spacing2,
                children: _statusOptions.map(
                  (status) => FilterChip(
                    label: Text(_getStatusText(status)),
                    selected: _selectedStatus == status,
                    onSelected: (selected) {
                      setState(() {
                        _selectedStatus = selected ? status : null;
                      });
                    },
                    backgroundColor: AppTheme.surfaceElevated,
                    selectedColor: AppTheme.primaryPurple.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: _selectedStatus == status
                          ? AppTheme.primaryPurple
                          : AppTheme.secondaryText,
                      fontWeight: FontWeight.w500,
                    ),
                    side: BorderSide(
                      color: _selectedStatus == status
                          ? AppTheme.primaryPurple
                          : AppTheme.borderSubtle,
                    ),
                  ),
                ).toList(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _clearFilters,
            child: const Text('Clear All'),
          ),
          ThemedPrimaryButton(
            text: 'Apply',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      _selectedPriority = null;
      _selectedStatus = null;
    });
    Navigator.of(context).pop();
  }

  String _getActiveFiltersText() {
    final filters = <String>[];
    if (_selectedPriority != null) {
      filters.add('Priority: ${_getPriorityText(_selectedPriority!)}');
    }
    if (_selectedStatus != null) {
      filters.add('Status: ${_getStatusText(_selectedStatus!)}');
    }
    return filters.join(' • ');
  }

  String _getPriorityText(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.urgent:
        return 'Urgent';
      case TaskPriority.high:
        return 'High';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.low:
        return 'Low';
    }
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.completed:
        return 'Completed';
      case TaskStatus.cancelled:
        return 'Cancelled';
    }
  }

  List<TaskData> _getAllTasks() {
    return _mockTasks;
  }

  List<TaskData> _getPendingTasks() {
    return _mockTasks.where((task) => task.status == TaskStatus.pending).toList();
  }

  List<TaskData> _getInProgressTasks() {
    return _mockTasks.where((task) => task.status == TaskStatus.inProgress).toList();
  }

  List<TaskData> _getCompletedTasks() {
    return _mockTasks.where((task) => task.status == TaskStatus.completed).toList();
  }

  final List<TaskData> _mockTasks = [
    TaskData(
      id: '1',
      title: 'Clean kitchen counters',
      description: 'Sanitize all food preparation surfaces',
      priority: TaskPriority.urgent,
      status: TaskStatus.pending,
      assigneeName: 'John Doe',
      dueDate: DateTime.now().add(const Duration(hours: 2)),
      category: 'Kitchen',
      isUnsynced: false,
    ),
    TaskData(
      id: '2',
      title: 'Restock inventory',
      description: 'Check and replenish low stock items',
      priority: TaskPriority.high,
      status: TaskStatus.inProgress,
      assigneeName: 'Jane Smith',
      dueDate: DateTime.now().add(const Duration(hours: 6)),
      category: 'Inventory',
      isUnsynced: true,
    ),
    TaskData(
      id: '3',
      title: 'Customer service training',
      description: 'Conduct weekly staff training session',
      priority: TaskPriority.medium,
      status: TaskStatus.completed,
      assigneeName: 'Mike Johnson',
      dueDate: DateTime.now().subtract(const Duration(hours: 1)),
      category: 'Service',
      isUnsynced: false,
    ),
  ];
}

class TaskData {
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

  TaskData({
    required this.id,
    required this.title,
    this.description,
    required this.priority,
    required this.status,
    this.assigneeName,
    this.assigneeAvatar,
    this.dueDate,
    this.category,
    this.isUnsynced = false,
  });
}
