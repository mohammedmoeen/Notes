import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/service/notification_service.dart';

class BuildNotifications extends StatelessWidget {
  const BuildNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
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
    );
  }
}
