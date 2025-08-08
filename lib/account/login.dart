import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/component/progress.dart';

import 'package:restodashboard/config.dart';
import 'package:restodashboard/account/login_data.dart';
import 'package:restodashboard/provider/loading.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isloading = false;
  TextEditingController txtmobile = TextEditingController();
  TextEditingController txtpwd = TextEditingController();
  void login(BuildContext context, load) async {
    if (txtmobile.text.isNotEmpty && txtpwd.text.isNotEmpty) {
      isloading = true;
      load.addLoading();
      bool res = await loginUser(txtmobile.text, txtpwd.text, context);
      isloading = res;
      load.addLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: Directionality(
                textDirection: TextDirection.rtl,
                child: Form(
                  child: ListView(children: [
                    Container(
                      padding: const EdgeInsets.all(8.0),
                      margin: const EdgeInsets.all(8.0),
                      child: Text(
                        'قم بتسجيل الدخول\nالى حسابك',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.all(10.0),
                      padding: EdgeInsets.only(left: 20.0, right: 20.0),
                      child: TextFormField(
                        controller: txtmobile,
                        decoration: InputDecoration(
                          hintText: " الموبايل",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0)),
                          hintStyle: const TextStyle(
                            fontSize: 13.0,
                            color: Colors.grey,
                          ),
                          hintFadeDuration: Duration(microseconds: 300),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return "الرجاء ادخال بريد الكتروني صالح";
                          }
                          return null;
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(10.0),
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: TextFormField(
                        controller: txtpwd,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "كلمة المرور",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0)),
                          hintStyle: const TextStyle(
                            fontSize: 13.0,
                            color: Colors.grey,
                          ),
                          hintFadeDuration: Duration(microseconds: 300),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty || value.length < 6) {
                            return " الرجاء ادخال كلمة المرور صالحة";
                          }
                          return null;
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 15.0),
                      child: GestureDetector(
                        onTap: () {
                          /*  Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => Forgetpassword()));*/
                        },
                        child: const Text(
                          "هل نسيت كلمة المرور؟",
                          style: TextStyle(
                            color: Colors.black26,
                            fontWeight: FontWeight.bold,
                            fontSize: 13.0,
                          ),
                        ),
                      ),
                    ),
                    Consumer<LoadingControl>(builder: (context, load, child) {
                      return isloading
                          ? circularProgress()
                          : MaterialButton(
                              onPressed: () {
                                login(context, load);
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
                                  "تسجيل الدخول",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17.0),
                                ),
                              ),
                            );
                    })
                  ]),
                ),
              )),
              Container(
                child: GestureDetector(
                  onTap: () {
                    /*     Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Register()));*/
                  },
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "قم بإنشاء حساب",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(
                          width: 10.0,
                        ),
                        const Text(
                          'ليس لديك حساب ؟',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15.0,
                              color: Colors.grey,
                              fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
