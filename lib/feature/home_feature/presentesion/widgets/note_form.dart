import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../data/models/note_model.dart';
import 'body_form.dart';

class NoteForm extends StatefulWidget {
  const NoteForm({super.key, this.note});

  final NoteModel? note;

  @override
  State<NoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends State<NoteForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController titleController;
  late final TextEditingController subTitleController;
  late final TextEditingController dateController;
  late final TextEditingController timeController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.note?.title);

    subTitleController = TextEditingController(text: widget.note?.subTitle);

    dateController = TextEditingController(text: widget.note?.date);

    timeController = TextEditingController(text: widget.note?.time);
  }

  @override
  void dispose() {
    titleController.dispose();
    subTitleController.dispose();
    dateController.dispose();
    timeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.spacingL),
        child: BodyForm(
          textEditingControllerTitle: titleController,
          textEditingControllerSubTitle: subTitleController,
          textEditingControllerDate: dateController,
          textEditingControllerTime: timeController,
          formKey: formKey,
          note: widget.note,
        ),
      ),
    );
  }
}
