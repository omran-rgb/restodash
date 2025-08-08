import 'dart:convert';

import 'package:restodashboard/home/home.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:restodashboard/config.dart';

Future<bool> loginUser(
    String use_mobile, String use_pwd, BuildContext context) async {
  String url =
      "${path_api}users/login.php?use_pwd=$use_pwd&use_mobile=$use_mobile&token=$token";
  try {
    http.Response response = await http.get(Uri.parse(url));
    if (json.decode(response.body)['code'] == "200") {
      Map arr = json.decode(response.body)['message'];
      SharedPreferences sh = await SharedPreferences.getInstance();
      sh.setInt(G_user_id, arr["use_id"] as int);
      sh.setString(G_user_name, arr["use_name"]);
      // sh.setString(G_user_images, arr["use_image"]);
      sh.setInt(G_user_mobile, arr["use_mobile"] as int);
      Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => const Home()));
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.grey[400],
          margin: EdgeInsets.all(10.0),
          content: Text("تم تسجيل الدخول")));
      return true;
    } else {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.grey[400],
          margin: EdgeInsets.all(10.0),
          content: Text("حدث خطأ  ")));
      return false;
    }
  } catch (on) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.grey[400],
        margin: const EdgeInsets.all(10.0),
        content: const Text("Fail to connect with server")));
    return false;
  }
}
