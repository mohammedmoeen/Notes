import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/note_model.dart';
import '../cubits/notes_cubit/notes_cubit.dart';
import 'body_note_date_time.dart';

class BodyNote extends StatelessWidget {
  const BodyNote({super.key, required this.note});

  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                onChanged: (value) {
                  BlocProvider.of<NotesCubit>(context).toggleNote(note);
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

          BodyNoteDateTime(note: note),

          const SizedBox(height: AppSizes.spacingM),

          Text(
            note.isCompleted ? AppStrings.completed : AppStrings.notCompleted,
            style: const TextStyle(
              fontSize: AppSizes.fontSmall,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
