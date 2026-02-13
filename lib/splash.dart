import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/api/fatch_api.dart';
import 'package:smart_travel_planner/controller/getxController.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/userModel.dart';
import 'package:smart_travel_planner/screens/loginSignup/ui/login_Signup.dart';
import 'package:smart_travel_planner/screens/main_page_controller.dart';

class VentureSplash extends StatefulWidget {
  const VentureSplash({super.key});

  @override
  State<VentureSplash> createState() => _VentureSplashState();
}

class _VentureSplashState extends State<VentureSplash> {
  SharedPreferences? pref;
  final gtx = Get.put(Getx());
  @override
  void initState() {
    gotoNext();
    // TODO: implement initState
    super.initState();
  }

  Future getData() async {
    pref = await SharedPreferences.getInstance();
    gtx.isLogin.value = pref?.getBool('IsLogin') ?? false;
    UserData.user = UserModel(
      name: pref?.getString('name') ?? "",
      email: pref?.getString('email') ?? "",
      password: pref?.getString('password') ?? "",
      pic: pref?.getString('pic') ?? "",
    );
    HomeData.homeData = await getplace('london', "3");
    if (mounted) {
      setState(() {});
    }
    log(UserData.user.toString());
  }

  void gotoNext() {
    getData().whenComplete(
      () => Get.offAll(
        () => Obx(
          () =>
              gtx.isLogin.value ? MainPageController() : LoginSignup(state: 0),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/splash.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisAlignment: .spaceAround,
                spacing: 50,
                children: [
                  Column(
                    spacing: 10,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage('assets/logo.png'),
                      ),
                      Text(
                        'SMART TRAVEL PLANNER',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'Start Your Journey',
                        style: TextStyle(fontSize: 18, color: Colors.white70),
                      ),
                    ],
                  ),
                  Column(
                    spacing: 30,
                    children: [
                      LinearProgressIndicator(
                        backgroundColor: Colors.white24,
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(10),
                        minHeight: 6,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            'wait, app getting ready',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'Version 1.0.4',
                        style: TextStyle(color: Colors.white38, fontSize: 12),
                      ),
                      Text(
                        'SMART TRAVEL PLANNER',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
