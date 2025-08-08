import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:shared_preferences/shared_preferences.dart';

Color primaryColor = const Color(0xfffd8839);
bool isSignup = true;
const String token = "addASDSfSdfgdfgsfgdf4578578dfsf84sd8f48zdfz8d8d4f84fgh";

const String path_api = "http://192.168.43.15/flutterestofood/api/";
const String path_images = "http://192.168.43.15/flutterestofood/images/";

const String G_user_id = "use_id";
int? G_user_id_val;
const String G_user_name = "use_name";
const String G_user_mobile = "use_mobile";
const String G_user_images = "use_image";

SharedPreferences? prefs;
