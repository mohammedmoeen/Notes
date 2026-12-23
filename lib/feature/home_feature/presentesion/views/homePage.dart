import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:untitledtest/core/constants/app_strings.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/service/notification_service.dart';
import '../../data/models/note_model.dart';
import '../widgets/cards_note.dart';
import '../widgets/defult_page.dart';
import 'form_floating.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final box = Hive.box<NoteModel>(AppConstants.kNotesBox);
  late final StreamSubscription<BoxEvent> subscription;
  @override
  void initState() {
    super.initState();
    subscription = box.watch().listen((event) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName, style: TextStyle(fontSize: 20)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () async {
              final allowed = await NotificationService.requestPermissions();

              if (!allowed) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppStrings.permissionDenied)),
                  );
                }

                return;
              }

              await NotificationService.scheduleNotification(
                id: 999999,
                title: AppStrings.titleTask,
                body: AppStrings.bodyTask,
                dateTime: DateTime.now().add(Duration(seconds: 15)),
              );
            },
          ),
        ],
      ),

      body: box.isEmpty
          ? DefultPage()
          : ListView.builder(
              itemCount: box.length,
              itemBuilder: (context, index) {
                return CardsNote(note: box.getAt(index)!);
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            useSafeArea: true,
            context: context,
            builder: (context) {
              return FormFloating();
            },
          );
        },

        child: Icon(Icons.add),
      ),
    );
  }
}
