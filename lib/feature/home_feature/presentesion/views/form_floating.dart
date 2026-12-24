import 'package:flutter/material.dart';
import 'package:untitledtest/core/constants/app_sizes.dart';

import '../widgets/note_form.dart';

class FormFloating extends StatelessWidget {
  const FormFloating({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSizes.spacingL),
      child: const NoteForm(),
    );
  }
}
