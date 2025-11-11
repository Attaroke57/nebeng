import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nebeng/Page/Login/Binding.dart';
import 'package:nebeng/Page/Login/LoginPage.dart';
// import 'bindings/login_binding.dart';
// import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Nebeng Login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      initialBinding: LoginBinding(),
      home: const LoginPage(),
    );
  }
}