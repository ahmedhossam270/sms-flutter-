import 'package:flutter/material.dart';

import '../models/notification_model.dart';
import 'notification_tile.dart';

class NotificationsContainer extends StatelessWidget {
  final List<NotificationModel> notifications;

  const NotificationsContainer({
    super.key,
    required this.notifications,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x12000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              const Text(
                "Recent Notifications",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1F2A44),
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "${notifications.length} Notifications",
                style: const TextStyle(
                  color: Color(0xff8A94A6),
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 22),

              if (notifications.isEmpty)

                const Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 70,
                  ),
                  child: Center(
                    child: Column(
                      children: [

                        Icon(
                          Icons.notifications_none_rounded,
                          size: 70,
                          color: Color(0xffD1D5DB),
                        ),

                        SizedBox(height: 20),

                        Text(
                          "No Notifications Yet",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff1F2A44),
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          "You're all caught up.",
                          style: TextStyle(
                            color: Color(0xff9CA3AF),
                          ),
                        ),

                      ],
                    ),
                  ),
                )

              else

                ListView.builder(
                  shrinkWrap: true,
                  physics:
                  const NeverScrollableScrollPhysics(),
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {

                    return Column(
                      children: [

                        NotificationTile(
                          notification:
                          notifications[index],
                        ),

                        if (index !=
                            notifications.length - 1)

                          const Divider(
                            height: 1,
                            thickness: .8,
                            color: Color(0xffECECEC),
                          ),

                      ],
                    );

                  },
                ),

            ],
          ),
        ),
      ),
    );
  }
}