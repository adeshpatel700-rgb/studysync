// lib/screens/study/create_session_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../providers/study_provider.dart';
import '../../models/study_session.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/animations.dart';
import '../../widgets/common/animated_button.dart';
import 'focus_timer_screen.dart';

class CreateSessionScreen extends StatefulWidget {
  @override
  _CreateSessionScreenState createState() => _CreateSessionScreenState();
}

class _CreateSessionScreenState extends State<CreateSessionScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  late AnimationController _animationController;

  String _selectedCategory = 'General';

  final List<String> _categories = [
    'General',
    'Mathematics',
    'Science',
    'Literature',
    'History',
    'Programming',
    'Language',
    'Art',
    'Music',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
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

  void _createSession() async {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context); // Close create session screen

      // Navigate to focus timer
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FocusTimerScreen(
            title: _titleController.text.trim(),
            category: _selectedCategory,
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('New Study Session'),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              AppAnimations.slideInFromBottom(
                controller: _animationController,
                delay: 0.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.play_circle,
                        size: 32,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Start Focus Session',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppTheme.darkTextPrimary
                            : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Study as long as you need with real-time focus tracking',
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppTheme.darkTextSecondary
                            : AppTheme.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Title field
              AppAnimations.slideInFromBottom(
                controller: _animationController,
                delay: 0.1,
                child: TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'What are you studying?',
                    hintText: 'e.g., Math Problem Solving, Reading Chapter 5',
                    prefixIcon: Icon(Icons.school),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter what you\'ll be studying';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Description field
              AppAnimations.slideInFromBottom(
                controller: _animationController,
                delay: 0.2,
                child: TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Notes (optional)',
                    hintText: 'Any specific goals or notes for this session?',
                    prefixIcon: Icon(Icons.note_outlined),
                    alignLabelWithHint: true,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Category selection
              AppAnimations.slideInFromBottom(
                controller: _animationController,
                delay: 0.3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Subject Category',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppTheme.darkTextPrimary
                            : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppTheme.darkSurfaceColor
                            : AppTheme.surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppTheme.darkTextLight.withOpacity(0.3)
                              : AppTheme.textLight.withOpacity(0.3),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedCategory,
                          isExpanded: true,
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: AppTheme.primaryColor,
                          ),
                          items: _categories.map((category) {
                            return DropdownMenuItem(
                              value: category,
                              child: Row(
                                children: [
                                  Icon(
                                    _getCategoryIcon(category),
                                    size: 20,
                                    color: AppTheme.primaryColor,
                                  ),
                                  SizedBox(width: 12),
                                  Text(category),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedCategory = value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Focus info card
              AppAnimations.slideInFromBottom(
                controller: _animationController,
                delay: 0.4,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.primaryColor.withOpacity(0.1),
                        AppTheme.secondaryColor.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.primaryColor.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.visibility,
                            color: AppTheme.primaryColor,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Focus Tracking Features',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primaryColor,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.timer,
                              size: 16,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppTheme.darkTextSecondary
                                  : AppTheme.textSecondary),
                          SizedBox(width: 8),
                          Expanded(
                              child: Text(
                                  'Live timer with distraction detection',
                                  style: TextStyle(fontSize: 13))),
                        ],
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.phone_android,
                              size: 16,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppTheme.darkTextSecondary
                                  : AppTheme.textSecondary),
                          SizedBox(width: 8),
                          Expanded(
                              child: Text(
                                  'Real-time alerts when you switch apps',
                                  style: TextStyle(fontSize: 13))),
                        ],
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.analytics,
                              size: 16,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppTheme.darkTextSecondary
                                  : AppTheme.textSecondary),
                          SizedBox(width: 8),
                          Expanded(
                              child: Text('Complete session statistics',
                                  style: TextStyle(fontSize: 13))),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Start button
              AppAnimations.slideInFromBottom(
                controller: _animationController,
                delay: 0.5,
                child: AnimatedButton(
                  text: 'Start Studying',
                  onPressed: _createSession,
                  isLoading: false,
                  icon: Icon(Icons.play_arrow, color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Mathematics':
        return Icons.calculate;
      case 'Science':
        return Icons.science;
      case 'Literature':
        return Icons.book;
      case 'History':
        return Icons.history_edu;
      case 'Programming':
        return Icons.code;
      case 'Language':
        return Icons.language;
      case 'Art':
        return Icons.palette;
      case 'Music':
        return Icons.music_note;
      case 'Other':
        return Icons.folder;
      default:
        return Icons.school;
    }
  }
}
