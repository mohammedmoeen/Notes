import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../data/models/note_model.dart';
import '../widgets/body_form.dart';

class EditNote extends StatefulWidget {
  const EditNote({super.key, required this.note});

  final NoteModel note;

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  final GlobalKey<FormState> formKey = GlobalKey();

  late final TextEditingController textEditingControllerTitle;
  late final TextEditingController textEditingControllerSubTitle;
  late final TextEditingController textEditingControllerDate;
  late final TextEditingController textEditingControllerTime;

  @override
  void initState() {
    super.initState();

    textEditingControllerTitle = TextEditingController(text: widget.note.title);

    textEditingControllerSubTitle = TextEditingController(
      text: widget.note.subTitle,
    );

    textEditingControllerDate = TextEditingController(text: widget.note.date);

    textEditingControllerTime = TextEditingController(text: widget.note.time);
  }

  @override
  void dispose() {
    disposeAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.spacingL),
              child: BodyForm(
                textEditingControllerTitle: textEditingControllerTitle,
                textEditingControllerSubTitle: textEditingControllerSubTitle,
                textEditingControllerDate: textEditingControllerDate,
                textEditingControllerTime: textEditingControllerTime,
                formKey: formKey,
                isEditing: true,
                note: widget.note,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void disposeAll() {
    textEditingControllerTitle.dispose();
    textEditingControllerSubTitle.dispose();
    textEditingControllerDate.dispose();
    textEditingControllerTime.dispose();
  }
}
