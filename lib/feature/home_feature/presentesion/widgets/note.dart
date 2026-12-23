import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/note_model.dart';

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
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      note.title,
                      style: TextStyle(
                        fontSize: AppSizes.fontTitle,
                        fontWeight: FontWeight.bold,
                        decoration: note.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),

                  Checkbox(
                    value: note.isCompleted,
                    onChanged: (value) async {
                      note.isCompleted = value!;

                      await note.save();
                    },
                  ),
                ],
              ),

              Text(
                note.subTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: AppSizes.fontMedium,
                  color: AppColors.description,
                ),
              ),

              const SizedBox(height: AppSizes.spacingL),

              Row(
                children: [
                  const Icon(Icons.calendar_month, size: AppSizes.iconSmall),

                  const SizedBox(width: AppSizes.spacingXS),

                  Text(note.date),

                  const SizedBox(width: AppSizes.spacingXL),

                  const Icon(Icons.access_time, size: AppSizes.iconSmall),

                  const SizedBox(width: AppSizes.spacingXS),

                  Text(note.time),
                ],
              ),

              const SizedBox(height: AppSizes.spacingM),

              Text(
                note.isCompleted
                    ? AppStrings.completed
                    : AppStrings.notCompleted,
                style: const TextStyle(
                  fontSize: AppSizes.fontSmall,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
