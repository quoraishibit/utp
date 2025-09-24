import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'viewmodels/mcq_viewmodel.dart';
import 'views/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(McqViewModel());
  runApp(GetMaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginPage(),
  ));
}
