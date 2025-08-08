import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:restodashboard/account/login.dart';
import 'package:restodashboard/category/category.dart';
import 'package:restodashboard/component/progress.dart';
import 'package:restodashboard/config.dart';
import 'package:restodashboard/function.dart';
import 'package:restodashboard/provider/loading.dart';
import 'package:restodashboard/category/category_data.dart';

class EditCategory extends StatefulWidget {
  int cat_index;
  CategoryData category;
  EditCategory({super.key, required this.category, required this.cat_index});

  @override
  State<EditCategory> createState() => _EditCategoryState();
}

class _EditCategoryState extends State<EditCategory> {
  bool isloading = false;

  TextEditingController txtcat_name = TextEditingController();
  TextEditingController txtcat_name_en = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  File? _image;
  final picker = ImagePicker();
  Future getImageGallery() async {
    var image = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      if (image != null) {
        _image = File(image.path);
      } else {
        print('No image selected.');
      }
    });
  }

  Future getImageCamera() async {
    var image = await picker.pickImage(source: ImageSource.camera);
    setState(() {
      if (image != null) {
        _image = File(image.path);
      } else {
        print('No image selected.');
      }
    });
  }

  void showSheetGallery(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.image),
                title: const Text("معرض الصور"),
                onTap: () {
                  getImageGallery();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text("كاميرا"),
                onTap: () {
                  getImageCamera();
                },
              ),
            ],
          );
        });
  }

  void updateDatacategory(context, LoadingControl load) async {
    bool myVaild = _formKey.currentState!.validate();
    load.addLoading();
    if (txtcat_name.text.isNotEmpty &&
        txtcat_name_en.text.isNotEmpty &&
        myVaild) {
      isloading = true;
      load.addLoading();
      Map<String, dynamic> arr = {
        'cat_id': widget.category.cat_id.toString(),
        "cat_name": txtcat_name.text,
        "cat_name_en": txtcat_name_en.text,
      };
      print(arr);
      bool res = await uploadFileWithData(_image, arr,
          "category/update_category.php", context, () => Category(), "update");
      categoryList[widget.cat_index].cat_name = txtcat_name.text;
      categoryList[widget.cat_index].cat_name_en = txtcat_name_en.text;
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
    txtcat_name.dispose();
    txtcat_name_en.dispose();
  }

  String imageEdit = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    txtcat_name.text = widget.category.cat_name;
    txtcat_name_en.text = widget.category.cat_name_en;
    _image = (widget.category.cat_thumb == null
            ? ""
            : File(path_images + "/category/" + widget.category.cat_thumb!))
        as File?;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("تعديل التصنيف "),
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
                          controller: txtcat_name,
                          decoration: InputDecoration(
                            fillColor: Colors.black,
                            hintText: "اسم التصنيف",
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
                            controller: txtcat_name_en,
                            decoration: InputDecoration(
                              fillColor: Colors.black,
                              hintText: " الاسم باللغة الانكليزية",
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
                              if (value!.isEmpty) {
                                return ' الرجاء ادخال  اسم ';
                              } else {
                                return null;
                              }
                            }),
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10.0),
                        padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                        child: IconButton(
                            icon: Icon(
                              Icons.image,
                              size: 60.0,
                              color: Colors.orange[400],
                            ),
                            onPressed: () {
                              showSheetGallery(context);
                            }),
                      ),
                      Container(
                        padding: const EdgeInsets.all(15.0),
                        child: _image == null
                            ? (imageEdit == ""
                                ? const Text("الصورة غير محددة")
                                : CachedNetworkImage(
                                    imageUrl: imageEdit,
                                    placeholder: (context, url) =>
                                        const CircularProgressIndicator(),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                  ))
                            : CachedNetworkImage(
                                imageUrl:
                                    imagePath + widget.category.cat_image!,
                                placeholder: (context, url) =>
                                    CircularProgressIndicator(),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error),
                              ),
                      ),
                      isloading
                          ? circularProgress()
                          : MaterialButton(
                              onPressed: () {
                                updateDatacategory(context, load);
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
