import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/note_model.dart';
import '../helpers/note_form_actions.dart';

class TextButtonCanselDelete extends StatelessWidget {
  const TextButtonCanselDelete({
    super.key,
    required this.isEditing,
    required this.note,
  });

  final bool isEditing;
  final NoteModel? note;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () async {
        if (isEditing) {
          await NoteFormActions.deleteNote(context, note!);
        } else {
          Navigator.pop(context);
        }
      },
      child: Text(
        isEditing ? AppStrings.deleteNote : AppStrings.cancel,
        style: const TextStyle(
          fontSize: AppSizes.fontMedium,
          color: AppColors.error,
        ),
      ),
    );
  }
}
