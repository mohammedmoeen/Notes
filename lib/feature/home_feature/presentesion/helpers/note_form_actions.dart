import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/note_model.dart';
import '../cubits/notes_cubit/notes_cubit.dart';

class NoteFormActions {
  static Future<void> addNote(
    BuildContext context, {
    required String title,
    required String subTitle,
    required String date,
    required String time,
  }) async {
    final note = NoteModel(
      title: title.trim(),
      subTitle: subTitle.trim(),
      date: date,
      time: time,
    );

    await BlocProvider.of<NotesCubit>(context).addNote(note);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  static Future<void> updateNote(
    BuildContext context,
    NoteModel note, {
    required String title,
    required String subTitle,
    required String date,
    required String time,
  }) async {
    await BlocProvider.of<NotesCubit>(context).updateNote(
      note,
      title: title.trim(),
      subTitle: subTitle.trim(),
      date: date,
      time: time,
    );

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  static Future<void> deleteNote(BuildContext context, NoteModel note) async {
    await BlocProvider.of<NotesCubit>(context).deleteNote(note);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }
}
