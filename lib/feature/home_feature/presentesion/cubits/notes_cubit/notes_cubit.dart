import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../data/models/note_model.dart';
import 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial());

  final box = Hive.box<NoteModel>(AppConstants.kNotesBox);

  void fetchAllNotes() {
    try {
      final notes = box.values.toList();

      emit(NotesSuccess(notes: notes));
    } catch (e) {
      emit(NotesFailure(errorMessage: e.toString()));
    }
  }

  // Add Note
  Future<void> addNote(NoteModel note) async {
    try {
      await box.add(note);

      fetchAllNotes();
    } catch (e) {
      emit(NotesFailure(errorMessage: e.toString()));
    }
  }

  // Update Note
  Future<void> updateNote(
    NoteModel note, {
    required String title,
    required String subTitle,
    required String date,
    required String time,
  }) async {
    try {
      note.title = title;
      note.subTitle = subTitle;
      note.date = date;
      note.time = time;

      await note.save();

      fetchAllNotes();
    } catch (e) {
      emit(NotesFailure(errorMessage: e.toString()));
    }
  }

  // Delete Note
  Future<void> deleteNote(NoteModel note) async {
    try {
      await note.delete();

      fetchAllNotes();
    } catch (e) {
      emit(NotesFailure(errorMessage: e.toString()));
    }
  }

  // Toggle Note Status
  Future<void> toggleNote(NoteModel note) async {
    try {
      note.isCompleted = !note.isCompleted;

      await note.save();

      fetchAllNotes();
    } catch (e) {
      emit(NotesFailure(errorMessage: e.toString()));
    }
  }
}
