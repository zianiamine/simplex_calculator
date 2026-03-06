import 'package:appproject/home/Tables.dart';
import 'package:appproject/home/equation.dart';
import 'package:appproject/home/hompepage.dart';
import 'package:flutter/material.dart';

bool islogin = false;
Future<void> main() async {
  runApp(MyApp());
}

// ignore: use_key_in_widget_constructors
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
