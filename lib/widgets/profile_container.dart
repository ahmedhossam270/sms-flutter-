import 'package:flutter/material.dart';
import '../models/profile_model.dart';
import 'info_tile.dart';

class ProfileContainer extends StatelessWidget {
  final ProfileModel profile;

  const ProfileContainer({
    super.key,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 25,
          ),
          child: Column(
            children: [

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Profile Overview",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff1F2A44),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Stack(
                clipBehavior: Clip.none,
                children: [

                  CircleAvatar(
                    radius: 60,
                    backgroundImage:
                    profile.profileImage.isNotEmpty
                        ? NetworkImage(profile.profileImage)
                        : const AssetImage(
                      "assets/images/profile.png",
                    ) as ImageProvider,
                  ),

                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Image.asset(
                      "assets/images/camera.png",
                      width: 34,
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 22),

              Text(
                profile.fullName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1F2A44),
                ),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffD8F5D5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Text(
                  "Active Student",
                  style: TextStyle(
                    color: Color(0xff2E7D32),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              const Divider(),

              InfoTile(
                image: "assets/icons/grade.png",
                title: "Grade",
                value: profile.gradeName,
              ),

              const Divider(),

              InfoTile(
                image: "assets/icons/class.png",
                title: "Class",
                value: profile.className,
              ),

              const Divider(),

              InfoTile(
                image: "assets/icons/national_id.png",
                title: "National ID",
                value: profile.nationalId.toString(),
              ),

              const Divider(),

              InfoTile(
                image: "assets/icons/student_id.png",
                title: "Student ID",
                value: profile.studentId.toString(),
              ),

              const Divider(),

              InfoTile(
                image: "assets/icons/email.png",
                title: "Email",
                value: profile.email,
              ),

              const Divider(),

              InfoTile(
                image: "assets/icons/phone.png",
                title: "Phone Number",
                value: profile.phoneNumber.toString(),
              ),

              const Divider(),

              InfoTile(
                image: "assets/icons/birthday.png",
                title: "Date Of Birth",
                value: profile.birthDate,
              ),

            ],
          ),
        ),
      ),
    );
  }
}