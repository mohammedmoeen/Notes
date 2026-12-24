import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_buttom.dart';
import '../../data/models/note_model.dart';
import '../helpers/note_form_actions.dart';

class ButtonAddUpdate extends StatelessWidget {
  const ButtonAddUpdate({
    super.key,
    required this.isEditing,
    required this.formKey,
    required this.note,
    required this.textEditingControllerTitle,
    required this.textEditingControllerSubTitle,
    required this.textEditingControllerDate,
    required this.textEditingControllerTime,
  });

  final bool isEditing;
  final GlobalKey<FormState> formKey;
  final NoteModel? note;
  final TextEditingController textEditingControllerTitle;
  final TextEditingController textEditingControllerSubTitle;
  final TextEditingController textEditingControllerDate;
  final TextEditingController textEditingControllerTime;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: isEditing ? AppStrings.saveChanges : AppStrings.add,
      function: () async {
        if (formKey.currentState!.validate()) {
          formKey.currentState!.save();

          if (isEditing) {
            await NoteFormActions.updateNote(
              context,
              note!,
              title: textEditingControllerTitle.text,
              subTitle: textEditingControllerSubTitle.text,
              date: textEditingControllerDate.text,
              time: textEditingControllerTime.text,
            );
          } else {
            await NoteFormActions.addNote(
              context,
              title: textEditingControllerTitle.text,
              subTitle: textEditingControllerSubTitle.text,
              date: textEditingControllerDate.text,
              time: textEditingControllerTime.text,
            );
          }
        }
      },
    );
  }
}
