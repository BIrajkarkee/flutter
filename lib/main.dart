import 'package:flutter/material.dart';
import 'package:swastik/IdentityCardView.dart';
import 'package:swastik/app_route.dart';
import 'package:swastik/home_page.dart';
import 'package:swastik/multiplication_class.dart';
import 'package:swastik/secondclass.dart';
import 'package:swastik/simple_interest_class.dart';
import 'package:swastik/subtract_class.dart';
import 'package:swastik/swastikclass.dart';
import 'package:swastik/third_class.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoute.home,
      routes: AppRoute.getAppRoutes(),

    );

  }
}