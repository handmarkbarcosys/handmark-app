import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';
import 'app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Handmark Customer App',
      initialRoute: AppRoutes.mainTab, // splash,
      getPages: AppPages.pages,
    );
  }
}
