import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../data/models/note_model.dart';

class Note extends StatelessWidget {
  const Note({super.key, required this.note});
  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: note.isCompleted ? Colors.green : Colors.amberAccent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      note.title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        decoration: note.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                  ),

                  Checkbox(
                    value: note.isCompleted,
                    onChanged: (value) async {
                      note.isCompleted = value!;

                      await note.save();
                    },
                  ),
                ],
              ),

              Text(
                note.subTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),

              SizedBox(height: 16),

              Row(
                children: [
                  Icon(Icons.calendar_month, size: 18),
                  SizedBox(width: 5),
                  Text(note.date),

                  SizedBox(width: 20),

                  Icon(Icons.access_time, size: 18),
                  SizedBox(width: 5),
                  Text(note.time),
                ],
              ),

              SizedBox(height: 12),

              Text(
                note.isCompleted
                    ? AppStrings.completed
                    : AppStrings.notCompleted,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
