import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_buttom.dart';
import '../../data/models/note_model.dart';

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

        Row(
          children: [
            Expanded(
              child: CustomTextField(
                textEditingController: textEditingControllerDate,
                hintText: AppStrings.selectDate,
                labelText: AppStrings.date,
                icon: Icons.calendar_month,
                onTap: () {
                  selectDate(context);
                },
                readOnly: true,
              ),
            ),

            const SizedBox(width: AppSizes.spacingM),

            Expanded(
              child: CustomTextField(
                textEditingController: textEditingControllerTime,
                hintText: AppStrings.selectTime,
                labelText: AppStrings.time,
                icon: Icons.access_time,
                onTap: () {
                  selectTime(context);
                },
                readOnly: true,
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSizes.spacingXXL),

        CustomButton(
          text: isEditing ? AppStrings.saveChanges : AppStrings.add,
          function: () async {
            if (formKey.currentState!.validate()) {
              formKey.currentState!.save();

              if (isEditing) {
                await updateNote(context);
              } else {
                await addNote(context);
              }
            }
          },
        ),

        const SizedBox(height: AppSizes.spacingM),

        TextButton(
          onPressed: () async {
            if (isEditing) {
              await note!.delete();
            }

            if (context.mounted) {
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
        ),
      ],
    );
  }

  Future<void> addNote(BuildContext context) async {
    final note = NoteModel(
      title: textEditingControllerTitle.text.trim(),
      subTitle: textEditingControllerSubTitle.text.trim(),
      date: textEditingControllerDate.text,
      time: textEditingControllerTime.text,
    );

    final box = Hive.box<NoteModel>(AppConstants.kNotesBox);

    await box.add(note);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> updateNote(BuildContext context) async {
    note!.title = textEditingControllerTitle.text.trim();

    note!.subTitle = textEditingControllerSubTitle.text.trim();

    note!.date = textEditingControllerDate.text;

    note!.time = textEditingControllerTime.text;

    await note!.save();

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final now = DateTime.now();

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateUtils.dateOnly(now),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null && context.mounted) {
      textEditingControllerDate.text =
          '${pickedDate.day.toString().padLeft(2, '0')}/'
          '${pickedDate.month.toString().padLeft(2, '0')}/'
          '${pickedDate.year}';
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null && context.mounted) {
      textEditingControllerTime.text =
          '${pickedTime.hour.toString().padLeft(2, '0')}:'
          '${pickedTime.minute.toString().padLeft(2, '0')}';
    }
  }
}
