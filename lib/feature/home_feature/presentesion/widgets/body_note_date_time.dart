import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../data/models/note_model.dart';

class BodyNoteDateTime extends StatelessWidget {
  const BodyNoteDateTime({super.key, required this.note});

  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.calendar_month, size: AppSizes.iconSmall),

        const SizedBox(width: AppSizes.spacingXS),

        Text(note.date),

        const SizedBox(width: AppSizes.spacingXL),

        const Icon(Icons.access_time, size: AppSizes.iconSmall),

        const SizedBox(width: AppSizes.spacingXS),

        Text(note.time),
      ],
    );
  }
}
