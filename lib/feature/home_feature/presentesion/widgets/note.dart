import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../data/models/note_model.dart';
import 'body_note.dart';

class Note extends StatelessWidget {
  const Note({super.key, required this.note});

  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.spacingL),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: note.isCompleted
              ? AppColors.completedNote
              : AppColors.pendingNote,
          borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
        ),
        child: BodyNote(note: note),
      ),
    );
  }
}
