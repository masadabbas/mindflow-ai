import 'package:flutter/material.dart';
import '../shared/placeholder_screen.dart';
import '../../core/constants/string_constants.dart';

class RecordScreen extends StatelessWidget {
  const RecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.mic_rounded,
      title: StringConstants.navRecord,
      message: 'Record voice notes and transcribe them with AI.',
    );
  }
}
