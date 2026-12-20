import 'package:flutter/material.dart';

import '../widgets/body_form.dart';

class FormFloating extends StatefulWidget {
  const FormFloating({super.key});

  @override
  State<FormFloating> createState() => _FormFloatingState();
}

class _FormFloatingState extends State<FormFloating> {
  final GlobalKey<FormState> formKey = GlobalKey();

  final TextEditingController textEditingControllerTitle =
      TextEditingController();

  final TextEditingController textEditingControllerSubTitle =
      TextEditingController();
  final TextEditingController textEditingControllerDate =
      TextEditingController();

  final TextEditingController textEditingControllerTime =
      TextEditingController();
  @override
  void dispose() {
    disposeAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: BodyForm(
            textEditingControllerTitle: textEditingControllerTitle,
            textEditingControllerSubTitle: textEditingControllerSubTitle,
            textEditingControllerDate: textEditingControllerDate,
            textEditingControllerTime: textEditingControllerTime,
            formKey: formKey,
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
