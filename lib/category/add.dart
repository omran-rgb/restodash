import 'dart:io';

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
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:async/async.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  bool isloading = false;

  TextEditingController txtcat_name = TextEditingController();
  TextEditingController txtcat_name_en = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    txtcat_name.dispose();
    txtcat_name_en.dispose();
  }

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

  void saveData(context, LoadingControl load) async {
    bool myVaild = _formKey.currentState!.validate();
    load.addLoading();
    if (txtcat_name.text.isNotEmpty &&
        txtcat_name_en.text.isNotEmpty &&
        myVaild) {
      isloading = true;
      load.addLoading();
      Map arr = {
        "cat_name": txtcat_name.text,
        "cat_name_en": txtcat_name_en.text,
      };
      bool res = await uploadFileWithData(_image!, arr,
          "category/insert_category.php", context, () => Category(), "insert");
      /* await createData(
          arr, "category/insert_category.php?", context, () => Category());*/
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("اضافة تصنيف جديد"),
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
                            ? const Text("الصورة غير محددة")
                            : Image.file(
                                _image!,
                                width: 150.0,
                                height: 150.0,
                                fit: BoxFit.cover,
                              ),
                      ),
                      isloading
                          ? circularProgress()
                          : MaterialButton(
                              onPressed: () {
                                saveData(context, load);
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
