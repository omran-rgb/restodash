import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/account/login.dart';
import 'package:restodashboard/component/progress.dart';
import 'package:restodashboard/config.dart';
import 'package:restodashboard/function.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/users/users_data.dart';

class EditUsers extends StatefulWidget {
  final Map<String, dynamic> lst;
  int use_index;
  UsersData users;
  EditUsers(
      {super.key,
      required this.users,
      required this.lst,
      required this.use_index});

  @override
  State<EditUsers> createState() => _EditUsersState();
}

class _EditUsersState extends State<EditUsers> {
  bool isloading = false;
  bool checkActive = false;
  TextEditingController txtuseName = TextEditingController();
  TextEditingController txtusePwd = TextEditingController();
  TextEditingController txtuseMobile = TextEditingController();
  TextEditingController txtuseNote = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void updateDatauser(context, LoadingControl load) async {
    bool myVaild = _formKey.currentState!.validate();
    load.addLoading();
    if (txtuseName.text.isNotEmpty &&
        txtuseMobile.text.isNotEmpty &&
        txtusePwd.text.isNotEmpty &&
        myVaild) {
      isloading = true;
      load.addLoading();
      Map<String, dynamic> arr = {
        'use_id': widget.users.use_id.toString(),
        "use_name": txtuseName.text,
        "use_mobile": txtuseMobile.text,
        "use_pwd": txtusePwd.text,
        "use_active": checkActive ? "1" : "0",
        "use_note": txtuseNote.text,
      };
      bool res = await updateData(arr, "users/update_user.php?", context);
      userList[widget.use_index].use_name = txtuseName.text;
      userList[widget.use_index].use_mobile = int.parse(txtuseMobile.text);
      userList[widget.use_index].use_note = txtuseNote.text;

      userList[widget.use_index].use_pwd = txtusePwd.text;
      userList[widget.use_index].use_active = checkActive ? 1 : 0;
      isloading = res;
      load.addLoading();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.grey[400],
          margin: const EdgeInsets.all(10.0),
          content: const Text("please fill data")));
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    txtuseMobile.dispose();
    txtuseName.dispose();
    txtuseNote.dispose();
    txtusePwd.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    txtuseMobile.text = widget.users.use_mobile.toString();
    txtuseName.text = widget.users.use_name;
    txtuseNote.text = widget.users.use_note;
    txtusePwd.text = widget.lst['use_pwd'];
    if (widget.users.use_active == 1) {
      checkActive = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("اضافة مستخدم جديد"),
        centerTitle: true,
      ),
      body: SafeArea(
        // ignore: avoid_unnecessary_containers
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child:
                  Consumer<LoadingControl>(builder: (context, load, child) {
                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: Form(
                    key: _formKey,
                    child: ListView(children: [
                      Container(
                        margin: const EdgeInsets.all(10.0),
                        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                        child: TextFormField(
                          controller: txtuseName,
                          decoration: InputDecoration(
                            fillColor: Colors.black,
                            hintText: "اسم المستخدم",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            hintStyle: const TextStyle(
                              fontSize: 13.0,
                              color: Colors.grey,
                            ),
                            hintFadeDuration: const Duration(microseconds: 300),
                          ),
                          validator: (String? value) {
                            if (value!.isEmpty) {
                              return " الرجاء ادخال اسم صالح";
                            }
                          },
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(10.0),
                        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                        child: TextFormField(
                            controller: txtuseMobile,
                            keyboardType:
                                const TextInputType.numberWithOptions(),
                            decoration: InputDecoration(
                              hintText: " رقم الهاتف",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20.0)),
                              hintStyle: const TextStyle(
                                fontSize: 13.0,
                                color: Colors.grey,
                              ),
                              hintFadeDuration:
                                  const Duration(microseconds: 300),
                            ),
                            validator: (value) {
                              if (value!.isEmpty || value.length < 9) {
                                return ' الرجاء ادخال هاتف صحيح ';
                              } else {
                                return null;
                              }
                            }),
                      ),
                      Container(
                        margin: const EdgeInsets.all(10.0),
                        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                        child: TextFormField(
                            controller: txtusePwd,
                            decoration: InputDecoration(
                              fillColor: Colors.black,
                              hintText: "كلمة المرور",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              hintStyle: const TextStyle(
                                fontSize: 13.0,
                                color: Colors.grey,
                              ),
                              hintFadeDuration:
                                  const Duration(microseconds: 300),
                            ),
                            validator: (value) {
                              if (value!.isEmpty || value.length < 5) {
                                return ' الرجاء ادخال  كلمة مرور اكبر من 5 محارف ';
                              } else {
                                return null;
                              }
                            }),
                      ),
                      Container(
                          margin: const EdgeInsets.all(10.0),
                          padding:
                              const EdgeInsets.only(left: 20.0, right: 20.0),
                          child: Checkbox(
                              value: checkActive,
                              onChanged: (newValue) {
                                setState(() {
                                  checkActive = newValue!;
                                });
                              })),
                      Container(
                        margin: const EdgeInsets.all(10.0),
                        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                        child: TextFormField(
                          controller: txtuseNote,
                          maxLength: null,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                            fillColor: Colors.black,
                            hintText: " ملاحظات",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            hintStyle: const TextStyle(
                              fontSize: 13.0,
                              color: Colors.grey,
                            ),
                            hintFadeDuration: const Duration(microseconds: 300),
                          ),
                        ),
                      ),
                      isloading
                          ? circularProgress()
                          : MaterialButton(
                              onPressed: () {
                                updateDatauser(context, load);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.0),
                                  color: primaryColor,
                                ),
                                alignment: Alignment.center,
                                width: MediaQuery.of(context).size.width,
                                margin: EdgeInsets.all(8.0),
                                padding: EdgeInsets.all(10.0),
                                child: const Text(
                                  "حفظ",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17.0),
                                ),
                              ),
                            ),
                    ]),
                  ),
                );
              })),
            ],
          ),
        ),
      ),
    );
  }
}
