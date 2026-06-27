import 'package:flutter/material.dart';
import '../shared/placeholder_screen.dart';
import '../../core/constants/string_constants.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.calendar_month_rounded,
      title: StringConstants.navCalendar,
      message: 'View your schedule and upcoming events.',
    );
  }
}
