import 'package:flutter/material.dart';

import '../../data/models/note_model.dart';
import '../widgets/note_form.dart';

class EditNote extends StatelessWidget {
  const EditNote({super.key, required this.note});

  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(child: NoteForm(note: note)),
    );
  }
}
