import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/userModel.dart';
import 'package:smart_travel_planner/splash.dart';
import 'package:smart_travel_planner/utils/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme.lightTheme,
      home: Material(child: VentureSplash()),
    );
  }
}
