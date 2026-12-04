import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "PAS Flutter PPLG 3",
      initialRoute: Routes.loginPages,
      getPages: Routes.myPages,
    );
  }
}

//loginPages
//menuDrawerPages
//flutter run -d chrome --web-browser-flag "--disable-web-security"
//flutter run --android-skip-build-dependency-validation
