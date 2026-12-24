import 'package:flutter/material.dart';
import 'package:untitledtest/core/constants/app_strings.dart';

import '../widgets/build_notifications.dart';
import '../widgets/home_body.dart';
import 'form_floating.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName, style: TextStyle(fontSize: 20)),
        centerTitle: true,
        actions: [BuildNotifications()],
      ),

      body: HomeBody(),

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
