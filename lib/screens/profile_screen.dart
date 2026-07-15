import 'package:flutter/material.dart';

import '../models/profile_model.dart';
import '../services/profile_service.dart';
import '../widgets/profile_container.dart';
import '../widgets/profile_header.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  late Future<ProfileModel> profileFuture;

  @override
  void initState() {
    super.initState();
    profileFuture = ProfileService().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      body: SafeArea(
        child: FutureBuilder<ProfileModel>(
          future: profileFuture,

          builder: (context, snapshot) {

            if (snapshot.connectionState ==
                ConnectionState.waiting) {

              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {

              return Center(
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    const Text(
                      "Failed To Load Profile",
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(

                      onPressed: () {

                        setState(() {

                          profileFuture =
                              ProfileService()
                                  .getProfile();

                        });

                      },

                      child: const Text("Retry"),

                    ),

                  ],
                ),
              );
            }

            final profile = snapshot.data!;

            return SingleChildScrollView(

              child: Column(

                children: [

                  const SizedBox(height: 20),

                  const ProfileHeader(),

                  ProfileContainer(
                    profile: profile,
                  ),

                  const SizedBox(height: 20),

                ],
              ),
            );
          },
        ),
      ),
    );
  }
}                                                                    