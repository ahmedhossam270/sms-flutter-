import 'package:flutter/material.dart';

import '../models/notification_model.dart';
import '../services/notification_service.dart';
import '../widgets/notifications_container.dart';
import '../widgets/notifications_header.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {

  late Future<List<NotificationModel>>
  notificationsFuture;

  @override
  void initState() {
    super.initState();

    notificationsFuture =
        NotificationService()
            .getNotifications();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xffF5F6FA),

      body: SafeArea(

        child: FutureBuilder<
            List<NotificationModel>>(

          future: notificationsFuture,

          builder: (context, snapshot) {

            if (snapshot.connectionState ==
                ConnectionState.waiting) {

              return const Center(
                child:
                CircularProgressIndicator(),
              );

            }

            if (snapshot.hasError) {

              return Center(

                child: Column(

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    const Text(
                      "Failed To Load Notifications",
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    ElevatedButton(

                      onPressed: () {

                        setState(() {

                          notificationsFuture =
                              NotificationService()
                                  .getNotifications();

                        });

                      },

                      child: const Text(
                        "Retry",
                      ),

                    ),

                  ],

                ),

              );

            }

            final notifications =
            snapshot.data!;

            return SingleChildScrollView(

              child: Column(

                children: [

                  const NotificationsHeader(),

                  NotificationContainer(
                    notifications:
                    notifications,
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                ],

              ),

            );

          },

        ),

      ),

    );

  }

}