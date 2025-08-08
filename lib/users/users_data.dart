import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/function.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/users/edit.dart';
import 'package:restodashboard/users/users.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:restodashboard/config.dart';

List<UsersData> userList = [];

Future<Map<String, dynamic>> getUser(int use_id) async {
  String url = "${path_api}users/readuser_byid.php?use_id=$use_id&token=$token";
  http.Response response = await http.get(Uri.parse(url));
  if (json.decode(response.body)['code'] == "200") {
    Map<String, dynamic> arr = (json.decode(response.body)['message']);
    return arr;
  } else {
    return Map();
  }
}

class UsersData {
  int use_id;
  String use_name;
  String use_pwd;
  int use_mobile;
  int use_active;
  String use_lastdate;
  String use_note;
  UsersData(
      {required this.use_id,
      required this.use_name,
      required this.use_mobile,
      required this.use_active,
      required this.use_lastdate,
      required this.use_note,
      required this.use_pwd});
}

// ignore: must_be_immutable
class SingleUser extends StatelessWidget {
  int use_index;
  UsersData users;
  SingleUser({
    super.key,
    required this.use_index,
    required this.users,
  });

  @override
  Widget build(BuildContext context) {
    var myProv = Provider.of<LoadingControl>(context);
    return Card(
      child: Column(
        children: [
          Container(
            alignment: Alignment.topRight,
            child: GestureDetector(
                onTap: () {
                  userList.removeAt(use_index);
                  deleteData("use_id", users.use_id, "users/delete_user.php?");

                  myProv.addLoading();
                },
                child: Icon(
                  Icons.cancel,
                  color: primaryColor,
                )),
          ),
          Container(
            child: ListTile(
                title: Text(
                  users!.use_name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("${users.use_mobile}"),
                    Text(users.use_lastdate)
                  ],
                ),
                trailing: Container(
                  width: 30,
                  child: Row(
                    children: [
                      Container(
                        width: 30.0,
                        height: 30.0,
                        // padding: EdgeInsets.only(right: .0),
                        decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.white,
                              offset: Offset(0, 5),
                              blurRadius: 12.0,
                              spreadRadius: -5.0,
                              blurStyle: BlurStyle.outer,
                            )
                          ],
                          borderRadius: BorderRadius.circular(10.0),
                          color: primaryColor,
                        ),
                        child: IconButton(
                            onPressed: () async {
                              var arr = await getUser(users.use_id);
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EditUsers(
                                            lst: arr,
                                            users: users,
                                            use_index: use_index,
                                          )));
                            },
                            icon: const Icon(
                              size: 15.0,
                              Icons.edit,
                              color: Colors.white,
                            )),
                      ),
                    ],
                  ),
                )),
          ),
        ],
      ),
    );
  }
}
