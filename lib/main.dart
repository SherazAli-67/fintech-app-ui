import 'package:fintech_app_ui/constants/string_const.dart';
import 'package:fintech_app_ui/routing/routing.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      theme: ThemeData(
        brightness: .light,
        fontFamily: StringConst.appFontFamily,
      ),
      routerConfig: router,
      builder: (_, child)=> child!,
    );
  }
}
