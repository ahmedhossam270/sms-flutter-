import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/profile_model.dart';
import '../utils/api_constants.dart';

class ProfileService {

  Future<ProfileModel> getProfile() async {

    final response = await http.get(

      Uri.parse(ApiConstants.profile),

      headers: {

        "Content-Type": "application/json",

      },

    );

    print("========== PROFILE ==========");
    print("Status Code : ${response.statusCode}");
    print("Body : ${response.body}");

    if (response.statusCode == 200) {

      return ProfileModel.fromJson(
        jsonDecode(response.body),
      );

    }

    throw Exception(response.body);

  }

}