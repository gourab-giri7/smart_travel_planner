import 'package:flutter/material.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/userModel.dart';

class LoginSignupcontroller {
  static bool isvisibleForlogin = true,
      isvisiblePForsignin = true,
      isvisibleCPForsignin = true;
  static final logInkey = GlobalKey<FormState>(),
      signUpkey = GlobalKey<FormState>(),
      forgotKey = GlobalKey<FormState>();
  static final loginEmail = TextEditingController(),
      loginPassword = TextEditingController(),
      signUpPassword = TextEditingController(),
      signUpConfirmP = TextEditingController(),
      signUpName = TextEditingController(),
      signUpEmail = TextEditingController(),
      changePassword = TextEditingController(),
      changePEmail = TextEditingController();
  
  static void clearAllControllers() {
  loginEmail.clear();
  loginPassword.clear();
  signUpPassword.clear();
  signUpConfirmP.clear();
  signUpName.clear();
  signUpEmail.clear();
  changePassword.clear();
  changePEmail.clear();
}

  static void storeData() {
    UserData.user = UserModel(
      name: signUpName.text.trim(),
      email: signUpEmail.text.trim(),
      password: signUpPassword.text.trim(),
      pic: 'assets/profile.jpeg',
    );
  }

  static bool checkData() {
    if (UserData.user?.email == loginEmail.text.trim() &&
        UserData.user?.password == loginPassword.text.trim()) {
      return true;
    }
    return false;
  }
}
