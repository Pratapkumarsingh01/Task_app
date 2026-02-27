import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/themed_primary_button.dart';
import '../widgets/priority_badge.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  TaskPriority _selectedPriority = TaskPriority.medium;
  String _selectedCategory = 'Kitchen';
  String? _selectedAssignee;
  DateTime? _selectedDueDate;
  bool _isLoading = false;

  final List<String> _categories = [
    'Kitchen',
    'Service',
    'Cleaning',
    'Inventory',
    'Maintenance',
    'Admin',
    'Other',
  ];

  final List<String> _assignees = [
    'John Doe',
    'Jane Smith',
    'Mike Johnson',
    'Sarah Wilson',
    'Tom Brown',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      appBar: const CustomAppBar(
        title: 'Create Task',
        showBackButton: true,
      ),
      body: SlideTransition(
        position: _slideAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.spacing4),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Field
                _buildSectionTitle('Task Title'),
                const SizedBox(height: AppTheme.spacing3),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    hintText: 'Enter task title',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a task title';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: AppTheme.spacing6),
                
                // Description Field
                _buildSectionTitle('Description'),
                const SizedBox(height: AppTheme.spacing3),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    hintText: 'Add task details (optional)',
                  ),
                  maxLines: 4,
                  minLines: 2,
                ),
                
                const SizedBox(height: AppTheme.spacing6),
                
                // Priority Selection
                _buildSectionTitle('Priority'),
                const SizedBox(height: AppTheme.spacing3),
                _buildPrioritySelector(),
                
                const SizedBox(height: AppTheme.spacing6),
                
                // Category Selection
                _buildSectionTitle('Category'),
                const SizedBox(height: AppTheme.spacing3),
                _buildCategorySelector(),
                
                const SizedBox(height: AppTheme.spacing6),
                
                // Assignee Selection
                _buildSectionTitle('Assign To'),
                const SizedBox(height: AppTheme.spacing3),
                _buildAssigneeSelector(),
                
                const SizedBox(height: AppTheme.spacing6),
                
                // Due Date Selection
                _buildSectionTitle('Due Date'),
                const SizedBox(height: AppTheme.spacing3),
                _buildDueDateSelector(),
                
                const SizedBox(height: AppTheme.spacing8),
                
                // Create Button
                ThemedPrimaryButton(
                  text: 'Create Task',
                  isLoading: _isLoading,
                  onPressed: _createTask,
                  fullWidth: true,
                ),
                
                const SizedBox(height: AppTheme.spacing4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        fontFamily: AppTheme.fontFamily,
      ),
    );
  }

  Widget _buildPrioritySelector() {
    return Row(
      children: TaskPriority.values.map((priority) {
        final isSelected = _selectedPriority == priority;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedPriority = priority;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: AppTheme.spacing2),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing3,
                vertical: AppTheme.spacing4,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? _getPriorityColor(priority).withOpacity(0.1)
                    : AppTheme.surfaceElevated,
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                border: Border.all(
                  color: isSelected
                      ? _getPriorityColor(priority)
                      : AppTheme.borderSubtle,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    _getPriorityIcon(priority),
                    size: 24,
                    color: _getPriorityColor(priority),
                  ),
                  const SizedBox(height: AppTheme.spacing1),
                  Text(
                    _getPriorityText(priority),
                    style: TextStyle(
                      color: isSelected
                          ? _getPriorityColor(priority)
                          : AppTheme.secondaryText,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategorySelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: AppTheme.secondaryText,
          ),
          items: _categories.map((category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(
                category,
                style: const TextStyle(
                  color: AppTheme.primaryText,
                  fontSize: 16,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedCategory = value;
              });
            }
          },
        ),
      ),
    );
  }

  Widget _buildAssigneeSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacing4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedAssignee,
          isExpanded: true,
          hint: const Text(
            'Select assignee (optional)',
            style: TextStyle(
              color: AppTheme.secondaryText,
              fontSize: 16,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: AppTheme.secondaryText,
          ),
          items: _assignees.map((assignee) {
            return DropdownMenuItem<String>(
              value: assignee,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppTheme.primaryPurple.withOpacity(0.1),
                    child: Text(
                      assignee[0].toUpperCase(),
                      style: const TextStyle(
                        color: AppTheme.primaryPurple,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacing3),
                  Text(
                    assignee,
                    style: const TextStyle(
                      color: AppTheme.primaryText,
                      fontSize: 16,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedAssignee = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildDueDateSelector() {
    return GestureDetector(
      onTap: _selectDueDate,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppTheme.spacing4),
        decoration: BoxDecoration(
          color: AppTheme.surfaceElevated,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(color: AppTheme.borderSubtle),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              color: AppTheme.secondaryText,
              size: 20,
            ),
            const SizedBox(width: AppTheme.spacing3),
            Expanded(
              child: Text(
                _selectedDueDate != null
                    ? _formatDate(_selectedDueDate!)
                    : 'Select due date (optional)',
                style: TextStyle(
                  color: _selectedDueDate != null
                      ? AppTheme.primaryText
                      : AppTheme.secondaryText,
                  fontSize: 16,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
            ),
            if (_selectedDueDate != null)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedDueDate = null;
                  });
                },
                child: Icon(
                  Icons.clear,
                  color: AppTheme.secondaryText,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDueDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        setState(() {
          _selectedDueDate = DateTime(
            picked.year,
            picked.month,
            picked.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  Future<void> _createTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Task created successfully'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to create task'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(date.year, date.month, date.day);

    if (taskDate == today) {
      return 'Today at ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else if (taskDate == today.add(const Duration(days: 1))) {
      return 'Tomorrow at ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } else {
      return '${date.day}/${date.month}/${date.year} at ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    }
  }

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.urgent:
        return AppTheme.accentRed;
      case TaskPriority.high:
        return AppTheme.primaryPurple;
      case TaskPriority.medium:
        return AppTheme.warningYellow;
      case TaskPriority.low:
        return AppTheme.successGreen;
    }
  }

  IconData _getPriorityIcon(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.urgent:
        return Icons.priority_high;
      case TaskPriority.high:
        return Icons.keyboard_arrow_up;
      case TaskPriority.medium:
        return Icons.remove;
      case TaskPriority.low:
        return Icons.keyboard_arrow_down;
    }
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
}
