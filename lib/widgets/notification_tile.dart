import 'package:flutter/material.dart';
import '../models/notification_model.dart';

class NotificationTile extends StatelessWidget {
  final NotificationModel notification;

  const NotificationTile({
    super.key,
    required this.notification,
  });

  String getIcon() {
    switch (notification.type.toUpperCase()) {
      case "STUDENT":
        return "assets/icons/new_student.png";

      case "GRADE":
        return "assets/icons/grade.png";

      case "ASSIGNMENT":
        return "assets/icons/assignment.png";

      case "TRAINING":
        return "assets/icons/training.png";

      case "REPORT":
        return "assets/icons/report.png";

      case "SYSTEM":
        return "assets/icons/system.png";

      default:
        return "assets/icons/system.png";
    }
  }

  Color getBackgroundColor() {
    switch (notification.type.toUpperCase()) {
      case "STUDENT":
        return const Color(0xffEAF8EE);

      case "GRADE":
        return const Color(0xffEEF5FF);

      case "ASSIGNMENT":
        return const Color(0xffFFF7E8);

      case "TRAINING":
        return const Color(0xffF6EEFF);

      case "REPORT":
        return const Color(0xffFFECEC);

      default:
        return const Color(0xffF5F6FA);
    }
  }

  Color getAccentColor() {
    switch (notification.type.toUpperCase()) {
      case "STUDENT":
        return const Color(0xff22C55E);

      case "GRADE":
        return const Color(0xff3B82F6);

      case "ASSIGNMENT":
        return const Color(0xffF59E0B);

      case "TRAINING":
        return const Color(0xffA855F7);

      case "REPORT":
        return const Color(0xffEF4444);

      case "SYSTEM":
        return const Color(0xffF59E0B);

      default:
        return const Color(0xff6B7280);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 4,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: getBackgroundColor(),
                borderRadius: BorderRadius.circular(27),
                border: Border.all(
                  color: getAccentColor().withOpacity(.18),
                  width: 1.2,
                ),
              ),
              child: Center(
                child: Image.asset(
                  getIcon(),
                  width: 24,
                  height: 24,
                ),
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [

                      Expanded(
                        child: Text(
                          notification.title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xff1F2A44),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [

                          Text(
                            notification.sentAt,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xff9CA3AF),
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // مؤقتًا كل النقط خضراء
                          // ولما الباك يضيف isRead هنحولها أخضر/رمادي
                          Container(
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                              color: Color(0xff22C55E),
                              shape: BoxShape.circle,
                            ),
                          ),

                        ],
                      ),

                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    notification.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xff6B7280),
                      height: 1.55,
                    ),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}