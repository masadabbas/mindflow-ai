import 'package:flutter/material.dart';
import '../shared/placeholder_screen.dart';
import '../../core/constants/string_constants.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.check_circle_outline_rounded,
      title: StringConstants.navTasks,
      message: 'Manage your tasks and stay organized.',
    );
  }
}
