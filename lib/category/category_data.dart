import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/function.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/category/edit.dart';
import 'package:restodashboard/category/category.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:restodashboard/config.dart';

List<CategoryData> categoryList = [];

Future<Map<String, dynamic>> getCategory(int cat_id) async {
  String url =
      "${path_api}category/readcategory_byid.php?cat_id=$cat_id&token=$token";
  http.Response response = await http.get(Uri.parse(url));
  if (json.decode(response.body)['code'] == "200") {
    Map<String, dynamic> arr = (json.decode(response.body)['message']);
    return arr;
  } else {
    return Map();
  }
}

String imagePath = "${path_images}category/";

class CategoryData {
  int cat_id;
  String cat_name;
  String cat_name_en;
  String cat_regdate;
  String? cat_thumb;
  String? cat_image;

  CategoryData({
    required this.cat_id,
    required this.cat_name,
    required this.cat_name_en,
    required this.cat_regdate,
    required this.cat_thumb,
    required this.cat_image,
  });
}

// ignore: must_be_immutable
class SingleCategory extends StatelessWidget {
  int cat_index;
  CategoryData category;
  SingleCategory({
    super.key,
    required this.cat_index,
    required this.category,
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
                  categoryList.removeAt(cat_index);
                  deleteData("cat_id", category.cat_id,
                      "category/delete_category.php?");

                  myProv.addLoading();
                },
                child: Icon(
                  Icons.cancel,
                  color: primaryColor,
                )),
          ),
          Container(
            child: ListTile(
                leading: CachedNetworkImage(
                  imageUrl: imagePath + category.cat_thumb!,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
                title: Text(
                  category.cat_name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text(category.cat_regdate)],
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
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => EditCategory(
                                            category: category,
                                            cat_index: cat_index,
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
