import 'dart:io';

import 'package:async/async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:restodashboard/config.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';

import 'package:restodashboard/users/users.dart';

Future<bool> createData(Map arrInsert, String urlPage, BuildContext context,
    Widget Function() movePage) async {
  String url = "$path_api${urlPage}token=$token";

  try {
    http.Response response = await http.post(Uri.parse(url), body: arrInsert);
    if (kDebugMode) {
      print(response.body);
    }
    if (json.decode(response.body)['code'] == "200") {
      Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => movePage()));
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.grey[400],
          margin: const EdgeInsets.all(10.0),
          content: const Text("تم إضافة المستخدم")));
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

Future<bool> uploadFileWithData(
    dynamic imageFile,
    Map arrInsert,
    String urlPage,
    BuildContext context,
    Widget Function() movePage,
    String type) async {
  /* if (imageFile == null) {
    await SaveData(arrInsert, urlPage, context, movePage, type);
    return false;
  }*/
  var stream = http.ByteStream(imageFile.openRead());

  var length = await imageFile.length();
  String url = "$path_api$urlPage?token=$token";
  var uri = Uri.parse(url);
  print(uri.path);
  var request = http.MultipartRequest("POST", uri);
  var multipartFile = http.MultipartFile("file", stream, length,
      filename: basename(imageFile.path));
  for (var entry in arrInsert.entries) {
    request.fields[entry.key] = entry.value;
  }

  request.files.add(multipartFile);
  var response = await request.send();
  var responseBody = await response.stream.bytesToString();
  print(request.fields);
  if (response.statusCode == 200) {
    print('Response status: ${response.statusCode}');
    print('Response body: $responseBody');
    print("Send succefull");
    if (type == "update") {
      Navigator.pop(context);
    } else if (type == "insert") {
      Navigator.pop(context);
      Navigator.push(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => movePage()));
    }
    return true;
  } else {
    print("not send");
    return false;
  }
}

Future<bool> updateData(
    Map arrUpdate, String urlPage, BuildContext context) async {
  String url = "$path_api${urlPage}token=$token";

  // try {
  http.Response response = await http.post(Uri.parse(url), body: arrUpdate);
  if (kDebugMode) {
    print(response.body);
  }
  if (json.decode(response.body)['code'] == "200") {
    Navigator.pop(
      context,
    );
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.grey[400],
        margin: const EdgeInsets.all(10.0),
        content: const Text("تم  تعديل المستخدم")));
    return true;
  } else {
    if (kDebugMode) {
      print(response.body);
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.grey[400],
        margin: EdgeInsets.all(10.0),
        content: Text("حدث خطأ  ")));
    return false;
  }
  /*} catch (on) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.grey[400],
        margin: const EdgeInsets.all(10.0),
        content: const Text("Fail to connect with server")));
    return false;*/
}
//}

Future<List> getData(int count, String urlPage, String strSearch) async {
  String url =
      "${path_api}${urlPage}textsearch=$strSearch&start=$count&end=10&token=$token";
  http.Response response = await http.post(Uri.parse(url));
  if (json.decode(response.body)['code'] == "200") {
    List arr = (json.decode(response.body)['message']);
    return arr;
  } else {
    return List.empty();
  }
}

Future<bool> deleteData(String col_id, int val_id, String urlPage) async {
  String url = "${path_api}${urlPage}$col_id=$val_id&token=$token";
  http.Response response = await http.post(Uri.parse(url));
  if (json.decode(response.body)['code'] == "200") {
    return true;
  } else {
    return false;
  }
}
