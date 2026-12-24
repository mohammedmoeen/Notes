import 'package:flutter/material.dart';
import 'package:untitledtest/feature/home_feature/presentesion/widgets/text_button_cansel_delete.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../data/models/note_model.dart';
import 'body_form_date_time.dart';
import 'button_add_abdate.dart';

class BodyForm extends StatelessWidget {
  const BodyForm({
    super.key,
    required this.textEditingControllerTitle,
    required this.textEditingControllerSubTitle,
    required this.textEditingControllerDate,
    required this.textEditingControllerTime,
    required this.formKey,
    this.isEditing = false,
    this.note,
  });

  final TextEditingController textEditingControllerTitle;
  final TextEditingController textEditingControllerSubTitle;
  final TextEditingController textEditingControllerDate;
  final TextEditingController textEditingControllerTime;

  final GlobalKey<FormState> formKey;
  final bool isEditing;
  final NoteModel? note;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          isEditing ? AppStrings.editNote : AppStrings.addNote,
          style: const TextStyle(
            fontSize: AppSizes.fontExtraLarge,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: AppSizes.spacingXXL),

        CustomTextField(
          textEditingController: textEditingControllerTitle,
          hintText: AppStrings.titleHint,
          labelText: AppStrings.title,
          icon: Icons.title,
          textInputType: TextInputType.text,
          isRequired: true,
        ),

        const SizedBox(height: AppSizes.spacingL),

        CustomTextField(
          textEditingController: textEditingControllerSubTitle,
          hintText: AppStrings.contentHint,
          labelText: AppStrings.content,
          icon: Icons.content_paste,
          maxLines: 3,
          maxLength: 160,
          textInputType: TextInputType.multiline,
        ),

        const SizedBox(height: AppSizes.spacingL),

        BodyFormDateTime(
          textEditingControllerDate: textEditingControllerDate,
          textEditingControllerTime: textEditingControllerTime,
        ),

        const SizedBox(height: AppSizes.spacingXXL),

        ButtonAddUpdate(
          isEditing: isEditing,
          formKey: formKey,
          note: note,
          textEditingControllerTitle: textEditingControllerTitle,
          textEditingControllerSubTitle: textEditingControllerSubTitle,
          textEditingControllerDate: textEditingControllerDate,
          textEditingControllerTime: textEditingControllerTime,
        ),

        const SizedBox(height: AppSizes.spacingM),

        TextButtonCanselDelete(isEditing: isEditing, note: note),
      ],
    );
  }
}
