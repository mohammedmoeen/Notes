import 'package:flutter/material.dart';

import '../../data/models/note_model.dart';
import '../views/edit_note.dart';
import 'note.dart';

class CardsNote extends StatelessWidget {
  const CardsNote({super.key, required this.note});
  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 0, left: 16, right: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => EditNote(note: note)),
          );
        },
        child: Note(note: note),
      ),
    );
  }
}
