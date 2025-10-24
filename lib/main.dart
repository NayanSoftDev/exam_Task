import 'package:care_services_center/routes/apps_route/app_route.dart';
import 'package:care_services_center/routes/binding/apps_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'features/home/views/home_screen/home_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'SayaraHub',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      initialBinding: AppBindings(),
      getPages: AppRoutes.routes,
      home: HomeView(),
      debugShowCheckedModeBanner: false,
    );
  }
}