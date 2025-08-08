import 'package:flutter/material.dart';
import 'package:restodashboard/account/login.dart';
//import 'package:restofood/account/changepassword.dart';
//import 'package:restofood/account/myProfile.dart';
import 'package:restodashboard/config.dart';

class Mydrawer extends StatefulWidget {
  const Mydrawer({super.key});

  @override
  State<Mydrawer> createState() => _MydrawerState();
}

class _MydrawerState extends State<Mydrawer> {
  void logout(context) {
    prefs?.remove(G_user_id);
    prefs?.remove(G_user_mobile);
    prefs?.remove(G_user_name);
    prefs?.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.grey[400],
        margin: EdgeInsets.all(10.0),
        content: Text("تم تسجيل الخروج")));
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => const Login()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).copyWith(dividerColor: Colors.transparent);
    return Drawer(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(
                prefs!.getString(G_user_name) as String,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(
                prefs!.getInt(G_user_mobile).toString(),
                style: TextStyle(color: Colors.grey),
              ),
              currentAccountPicture: GestureDetector(
                child: CircleAvatar(
                  backgroundColor: primaryColor,
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                  ),
                ),
              ),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: const Text("الصفحة الرئيسية"),
                      leading: Icon(
                        Icons.home,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      /*   Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => CategoryA()));*/
                    },
                    child: ListTile(
                      title: const Text("قائمة التصنيفات"),
                      leading: Icon(
                        Icons.food_bank_outlined,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            //==============================start child account

            Theme(
              data: theme,
              child: ExpansionTile(
                title: const Text("حسابي"),
                leading: Padding(
                  padding: const EdgeInsets.only(right: 11.0),
                  child: Icon(
                    Icons.person,
                    color: primaryColor,
                  ),
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            /*    Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => MyProfile()));*/
                          },
                          child: ListTile(
                            title: const Text(
                              "تغيير الاعدادت الشخصية",
                              style: TextStyle(fontSize: 12),
                            ),
                            leading: Icon(
                              size: 17.0,
                              Icons.settings,
                              color: primaryColor,
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 18.0,
                            ),
                          ),
                        ),
                        const Divider(
                          color: Colors.black12,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            /*  Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ChangePassword()));*/
                          },
                          child: ListTile(
                            title: const Text(
                              "تغيير كلمة المرور",
                              style: TextStyle(fontSize: 12),
                            ),
                            leading: Icon(
                              size: 17.0,
                              Icons.lock_open,
                              color: primaryColor,
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 18.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: const Divider(
                color: Colors.black12,
              ),
            ),

            //==============================end child account
            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      /*   Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Favorite()));*/
                    },
                    child: ListTile(
                      title: const Text("قائمة المأكولات"),
                      leading: Icon(
                        Icons.favorite,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: const Text("طلبات الزبائن"),
                      leading: Icon(
                        Icons.history,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      /*  Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Traking()));*/
                    },
                    child: ListTile(
                      title: const Text("تتبع الطلبيات"),
                      leading: Icon(
                        Icons.delivery_dining,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: const Text("درج الوصفات"),
                      leading: Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      logout(context);
                    },
                    child: ListTile(
                      title: const Text("تسجيل خروج"),
                      leading: Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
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
