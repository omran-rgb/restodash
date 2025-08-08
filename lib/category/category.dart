import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/component/progress.dart';
import 'package:restodashboard/function.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/category/add.dart';
import 'package:restodashboard/config.dart';
import 'package:restodashboard/category/category_data.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  ScrollController? myScroll;
  int i = 0;
  GlobalKey<RefreshIndicatorState>? refKey;
  bool loadinglist = false;
  void getDataCategory(int count, String strSearch) async {
    loadinglist = true;
    setState(() {});
    List arr = await getData(count, "category/readcategory.php?", strSearch);
    for (int i = 0; i < arr.length; i++) {
      categoryList.add(CategoryData(
        cat_id: arr[i]["cat_id"],
        cat_name: arr[i]["cat_name"],
        cat_name_en: arr[i]["cat_name_en"],
        cat_regdate: arr[i]["cat_regdate"],
        cat_thumb: arr[i]["cat_thumb"],
        cat_image: arr[i]["cat_image"],
      ));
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
                    MaterialPageRoute(builder: (context) => AddCategory()));
              },
              child: const Text(
                "إضافة تصنيف جديد",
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
    getDataCategory(0, "");
    i = 0;
    myScroll?.addListener(() {
      if (myScroll?.position.pixels == myScroll?.position.maxScrollExtent) {
        i += 10;
        getDataCategory(i, "");
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    myScroll?.dispose();
    categoryList.clear();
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
          categoryList.clear();
          i = 0;
          getDataCategory(0, text);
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
          categoryList.clear();
          getDataCategory(0, "");
        },
        key: refKey,
        child: SafeArea(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Stack(children: [
              ListView.builder(
                  controller: myScroll,
                  itemCount: categoryList.length,
                  itemBuilder: (context, index) {
                    final item = categoryList[index];
                    return Dismissible(
                      direction: DismissDirection.startToEnd,
                      key: Key(item.cat_id.toString()),
                      child: (SingleCategory(
                        cat_index: index,
                        category: categoryList[index],
                      )),
                      onDismissed: (direction) {
                        categoryList.remove(item);
                        deleteData("cat_id", item.cat_id,
                            "category/delete_category.php?");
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
