import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/component/progress.dart';
import 'package:restodashboard/function.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/users/add.dart';
import 'package:restodashboard/users/edit.dart';
import 'package:restodashboard/config.dart';
import 'package:restodashboard/users/users_data.dart';

class Users extends StatefulWidget {
  const Users({super.key});

  @override
  State<Users> createState() => _UsersState();
}

class _UsersState extends State<Users> {
  ScrollController? myScroll;
  int i = 0;
  GlobalKey<RefreshIndicatorState>? refKey;
  bool loadinglist = false;
  void getDataUser(int count, String strSearch) async {
    loadinglist = true;
    setState(() {});
    List arr = await getData(count, "users/readuser.php?", strSearch);
    for (int i = 0; i < arr.length; i++) {
      userList.add(UsersData(
          use_id: arr[i]["use_id"],
          use_name: arr[i]["use_name"],
          use_pwd: arr[i]["use_pwd"],
          use_mobile: arr[i]["use_mobile"],
          use_active: arr[i]["use_active"],
          use_lastdate: arr[i]["use_lastdate"],
          use_note: arr[i]["use_note"]));
    }
    loadinglist = false;
    setState(() {});
  }

  Widget BottomScaffold() {
    return SizedBox(
      height: 50.0,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            height: 40.0,
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(40)),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AddUsers()));
              },
              child: const Text(
                "إضافة مستخدم جديد",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    myScroll = ScrollController();
    refKey = GlobalKey<RefreshIndicatorState>();
    getDataUser(0, "");
    i = 0;
    myScroll?.addListener(() {
      if (myScroll?.position.pixels == myScroll?.position.maxScrollExtent) {
        i += 10;
        getDataUser(i, "");
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    myScroll?.dispose();
    userList.clear();
  }

  Icon _searchIcon = Icon(Icons.search);
  Widget _appBarTitle = Text("ادارة المستخدم");
  void _searchPressed(LoadingControl myprov) {
    if (_searchIcon.icon == Icons.search) {
      _searchIcon = const Icon(Icons.close);
      _appBarTitle = TextField(
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search),
          hintText: "ابحث ...",
        ),
        style: const TextStyle(
          color: Colors.black,
        ),
        onChanged: (text) {
          userList.clear();
          i = 0;
          getDataUser(0, text);
          myprov.addLoading();
        },
      );
    } else {
      _searchIcon = const Icon(Icons.search);
      _appBarTitle = const Text("ادارة المستخدم");
    }
    myprov.addLoading();
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingControl>(context);
    return Scaffold(
      appBar: AppBar(
        title: _appBarTitle,
        centerTitle: true,
        actions: [
          Container(
            padding: const EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: () {
                _searchPressed(myProvider);
              },
              child: _searchIcon,
            ),
          )
        ],
      ),
      backgroundColor: Colors.grey[50],
      body: RefreshIndicator(
        onRefresh: () async {
          userList.clear();
          getDataUser(0, "");
        },
        key: refKey,
        child: SafeArea(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Stack(children: [
              ListView.builder(
                  controller: myScroll,
                  itemCount: userList.length,
                  itemBuilder: (context, index) {
                    final item = userList[index];
                    return Dismissible(
                      direction: DismissDirection.startToEnd,
                      key: Key(item.use_id.toString()),
                      child: (SingleUser(
                        use_index: index,
                        users: userList[index],
                      )),
                      onDismissed: (direction) {
                        userList.remove(item);
                        deleteData(
                            "use_id", item.use_id, "users/delete_user.php?");
                        myProvider.addLoading();
                      },
                    );
                  }),
              Positioned(
                bottom: 0,
                left: MediaQuery.of(context).size.width / 2,
                child: loadinglist ? circularProgress() : const SizedBox(),
              ),
            ]),
          ),
        ),
      ),
      bottomNavigationBar: BottomScaffold(),
    );
  }
}
