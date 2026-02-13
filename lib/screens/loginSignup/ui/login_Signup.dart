import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/userModel.dart';
import 'package:smart_travel_planner/screens/loginSignup/functions/login_SignupController.dart';
import 'package:smart_travel_planner/screens/main_page_controller.dart';
import 'package:smart_travel_planner/utils/widget/snakebar.dart';

class LoginSignup extends StatefulWidget {
  final int state;
  const LoginSignup({super.key, required this.state});

  @override
  State<LoginSignup> createState() => _LoginSignupState(state: state);
}

class _LoginSignupState extends State<LoginSignup> {
  final int state;
  _LoginSignupState({required this.state});

  SharedPreferences? pref;
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  getData() async {
    pref = await SharedPreferences.getInstance();
  }

  @override
  void dispose() {
    LoginSignupcontroller.clearAllControllers();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.heightOf(context) / 3.5,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black12,
                image: DecorationImage(
                  image: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBWt62rds_gXJ5dkV89ebRKjQR2TRcnh0e0TA1inGKvNFtnn442pe6OqJLt2-k_mT0DOeB3cN35Ttg5Ay9Dek5uY6bqdHRDRVbLPQzgqxoCrLFFoAour-7RHaGypZQRuXp4fwn_ZaT9geHNm5TQiTB6q_2tVw0_qmFih-GNff5a3pmNB3m80vK_bNik_z82G9sgXrdZHd3iNBJjQZPRDHKmSJIbQ1GWDav6yUEojD-na42def5nUlCMEa6eyR2VdUZ6AXrkKRxO8L4',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.black26),
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .end,
                      children: [
                        // venture text
                        Row(
                          spacing: 15,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Icon(
                                Icons.mode_of_travel_outlined,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Venture',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        // after venture text
                        Text(
                          'Stat Your Journney',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                        Text(
                          'Plan your dream vacation in minutes.',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ================= bottom part =====================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: DefaultTabController(
                initialIndex: state,
                length: 2,
                child: Column(
                  children: [
                    TabBar(
                      unselectedLabelColor: Colors.black12.withValues(
                        alpha: .5,
                      ),
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      labelColor: Colors.blue,
                      dividerColor: Colors.black12,
                      indicatorColor: Colors.blue,
                      indicatorWeight: 3,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabs: [
                        Tab(text: 'Log In'),
                        Tab(text: 'Sign UP'),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      height: 500,
                      child: TabBarView(
                        children: [
                          // ================= Log In ========================
                          Container(
                            margin: EdgeInsets.all(10),
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(offset: Offset(0, 0), blurRadius: 2),
                              ],
                            ),
                            child: Form(
                              key: LoginSignupcontroller.logInkey,
                              child: Column(
                                spacing: 20,
                                children: [
                                  Column(
                                    spacing: 10,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Email Address',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextFormField(
                                        controller:
                                            LoginSignupcontroller.loginEmail,
                                        autofillHints: [AutofillHints.email],
                                        onTapOutside: (event) {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        autovalidateMode:
                                            AutovalidateMode.onUnfocus,
                                        validator: (value) {
                                          if (value == '' || value == null) {
                                            return "Please Enter Email";
                                          }
                                          if (!value.isEmail) {
                                            return 'Enter valid email';
                                          }
                                          return null;
                                        },
                                        style: TextStyle(color: Colors.black),
                                        cursorColor: Colors.black,
                                        decoration: InputDecoration(
                                          fillColor: Colors.white,
                                          filled: true,
                                          alignLabelWithHint: true,
                                          hint: Text(
                                            'name@example.com',
                                            style: TextStyle(
                                              color: Colors.black45,
                                              fontSize: 15,
                                            ),
                                          ),
                                          prefixIcon: Icon(
                                            Icons.mail_outline,
                                            color: Colors.black45,
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.blueAccent,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            borderSide: BorderSide(
                                              color: Colors.black12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    spacing: 10,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Password',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextFormField(
                                        controller:
                                            LoginSignupcontroller.loginPassword,
                                        keyboardType:
                                            TextInputType.visiblePassword,
                                        autofillHints: [AutofillHints.password],
                                        onTapOutside: (event) {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        },
                                        autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        validator: (value) {
                                          if (value == '' || value == null) {
                                            return 'Please enter Password';
                                          }
                                          return null;
                                        },
                                        style: TextStyle(color: Colors.black),
                                        cursorColor: Colors.black,
                                        obscureText: LoginSignupcontroller
                                            .isvisibleForlogin,
                                        decoration: InputDecoration(
                                          hint: Text(
                                            '* * * * * *',
                                            style: TextStyle(
                                              color: Colors.black45,
                                              fontSize: 15,
                                            ),
                                          ),
                                          prefixIcon: Icon(
                                            Icons.lock_outline,
                                            color: Colors.black45,
                                          ),
                                          fillColor: Colors.white,
                                          filled: true,
                                          suffixIcon: InkWell(
                                            onTap: () {
                                              setState(() {
                                                LoginSignupcontroller
                                                        .isvisibleForlogin =
                                                    !LoginSignupcontroller
                                                        .isvisibleForlogin;
                                              });
                                            },
                                            child:
                                                (LoginSignupcontroller
                                                    .isvisibleForlogin)
                                                ? Icon(
                                                    Icons.visibility_off,
                                                    color: Colors.black45,
                                                  )
                                                : Icon(
                                                    Icons.visibility,
                                                    color: Colors.black45,
                                                  ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.blueAccent,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            borderSide: BorderSide(
                                              color: Colors.black12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        if (LoginSignupcontroller
                                            .logInkey
                                            .currentState!
                                            .validate()) {
                                          if (LoginSignupcontroller.checkData()) {
                                            showCustomSnackbar(
                                              title: 'Login Sucessfull',
                                              subtitle: 'Successfully login',
                                              backgroundColor: Colors.green,
                                              icon: Icons.login,
                                            );
                                            pref?.setBool('IsLogin', true);
                                            Get.offAll(
                                              () => MainPageController(),
                                              transition: Transition.fade,
                                            );
                                          } else {
                                            showCustomSnackbar(
                                              title: 'Login error',
                                              subtitle:
                                                  'login details wrong please try again',
                                              backgroundColor: Colors.red,
                                              icon: Icons.error,
                                            );
                                          }
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          side: BorderSide(
                                            color: Colors.blue,
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Log In ',
                                              style: TextStyle(
                                                fontSize: 18,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Icon(
                                              Icons.arrow_forward,
                                              color: Colors.white,
                                              size: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Don't have an account ? ",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          log('message');
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return LoginSignup(state: 1);
                                              },
                                            ),
                                          );
                                          setState(() {});
                                        },
                                        child: Text(
                                          'Sign Up',
                                          style: TextStyle(
                                            color: Colors.blue,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // ================= Sign Up ========================
                          Container(
                            margin: EdgeInsets.all(10),
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(offset: Offset(0, 0), blurRadius: 2),
                              ],
                            ),
                            child: Form(
                              key: LoginSignupcontroller.signUpkey,
                              child: Container(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  // mainAxisAlignment:
                                  //     MainAxisAlignment.spaceAround,
                                  spacing: 20,
                                  children: [
                                    TextFormField(
                                      controller:
                                          LoginSignupcontroller.signUpName,
                                      autofillHints: [AutofillHints.name],
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value == '') {
                                          return 'Please Enter name';
                                        }
                                        return null;
                                      },
                                      onTapUpOutside: (event) => FocusManager
                                          .instance
                                          .primaryFocus
                                          ?.unfocus(),
                                      style: TextStyle(color: Colors.black),
                                      cursorColor: Colors.black,
                                      decoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        label: Text(
                                          'Full Name',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                          ),
                                        ),
                                        hint: Text(
                                          'Name',
                                          style: TextStyle(
                                            color: Colors.black45,
                                            fontSize: 15,
                                          ),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.person,
                                          color: Colors.black45,
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.blueAccent,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          borderSide: BorderSide(
                                            color: Colors.black12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextFormField(
                                      controller:
                                          LoginSignupcontroller.signUpEmail,
                                      autofillHints: [AutofillHints.email],
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value == '' || value == null) {
                                          return "Please Enter Email";
                                        }
                                        if (!value.isEmail) {
                                          return 'Enter valid email';
                                        }
                                        return null;
                                      },
                                      onTapUpOutside: (event) => FocusManager
                                          .instance
                                          .primaryFocus
                                          ?.unfocus(),
                                      style: TextStyle(color: Colors.black),
                                      cursorColor: Colors.black,
                                      decoration: InputDecoration(
                                        label: Text(
                                          'Email',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                          ),
                                        ),
                                        hint: Text(
                                          'name@example.com',
                                          style: TextStyle(
                                            color: Colors.black45,
                                            fontSize: 15,
                                          ),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.mail_outline,
                                          color: Colors.black45,
                                        ),
                                        fillColor: Colors.white,
                                        filled: true,
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.blueAccent,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          borderSide: BorderSide(
                                            color: Colors.black12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextFormField(
                                      controller:
                                          LoginSignupcontroller.signUpPassword,
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value == '' || value == null) {
                                          return 'Please enter Password';
                                        }
                                        if (value.length < 6) {
                                          return 'The Password should be grether then 6 charecter';
                                        }
                                        return null;
                                      },
                                      obscureText: LoginSignupcontroller
                                          .isvisiblePForsignin,
                                      autofillHints: [AutofillHints.password],
                                      style: TextStyle(color: Colors.black),
                                      cursorColor: Colors.black,
                                      onTapOutside: (event) {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      onTapUpOutside: (event) => FocusManager
                                          .instance
                                          .primaryFocus
                                          ?.unfocus(),
                                      decoration: InputDecoration(
                                        label: Text(
                                          'Password',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                          ),
                                        ),
                                        hint: Text(
                                          'Password',
                                          style: TextStyle(
                                            color: Colors.black38,
                                            fontSize: 15,
                                          ),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.lock_outline,
                                          color: Colors.black45,
                                        ),
                                        fillColor: Colors.white,
                                        filled: true,
                                        suffixIcon: InkWell(
                                          onTap: () {
                                            LoginSignupcontroller
                                                    .isvisiblePForsignin =
                                                !LoginSignupcontroller
                                                    .isvisiblePForsignin;
                                            setState(() {});
                                          },
                                          child:
                                              (LoginSignupcontroller
                                                  .isvisiblePForsignin)
                                              ? Icon(
                                                  Icons.visibility_off,
                                                  color: Colors.black45,
                                                )
                                              : Icon(
                                                  Icons.visibility,
                                                  color: Colors.black45,
                                                ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.blueAccent,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          borderSide: BorderSide(
                                            color: Colors.black12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextFormField(
                                      controller:
                                          LoginSignupcontroller.signUpConfirmP,
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value == '' || value == null) {
                                          return 'Please enter Password';
                                        } else if (LoginSignupcontroller
                                                .signUpConfirmP
                                                .text !=
                                            LoginSignupcontroller
                                                .signUpPassword
                                                .text) {
                                          return 'Password should be match';
                                        }
                                        return null;
                                      },
                                      style: TextStyle(color: Colors.black),
                                      cursorColor: Colors.black,
                                      obscureText: LoginSignupcontroller
                                          .isvisibleCPForsignin,
                                      onTapUpOutside: (event) => FocusManager
                                          .instance
                                          .primaryFocus
                                          ?.unfocus(),

                                      decoration: InputDecoration(
                                        filled: true,
                                        label: Text(
                                          'Confirm Password',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                          ),
                                        ),
                                        hint: Text(
                                          'Confirm Password',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                          ),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.lock_outline_sharp,
                                          color: Colors.black45,
                                        ),
                                        fillColor: Colors.white,
                                        suffixIcon: InkWell(
                                          onTap: () {
                                            setState(() {
                                              LoginSignupcontroller
                                                      .isvisibleCPForsignin =
                                                  !LoginSignupcontroller
                                                      .isvisibleCPForsignin;
                                            });
                                          },
                                          child:
                                              (LoginSignupcontroller
                                                  .isvisibleCPForsignin)
                                              ? Icon(
                                                  Icons.visibility_off,
                                                  color: Colors.black45,
                                                )
                                              : Icon(
                                                  Icons.visibility,
                                                  color: Colors.black45,
                                                ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Colors.blueAccent,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          borderSide: BorderSide(
                                            color: Colors.black12,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 50,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          if (LoginSignupcontroller
                                              .signUpkey
                                              .currentState!
                                              .validate()) {
                                            LoginSignupcontroller.storeData();
                                            pref?.setString(
                                              'name',
                                              LoginSignupcontroller
                                                  .signUpName
                                                  .text
                                                  .trim(),
                                            );
                                            pref?.setString(
                                              'email',
                                              LoginSignupcontroller
                                                  .signUpEmail
                                                  .text
                                                  .trim(),
                                            );
                                            pref?.setString(
                                              'password',
                                              LoginSignupcontroller
                                                  .signUpPassword
                                                  .text
                                                  .trim(),
                                            );
                                            pref?.setString(
                                              'pic',
                                              'assets/profile.jpeg',
                                            );
                                            pref?.setBool('IsLogin', true);
                                            showCustomSnackbar(
                                              title: 'Sign Up Sucessfull',
                                              subtitle: 'Successfully Sign Up',
                                              backgroundColor: Colors.green,
                                              icon: Icons.login,
                                            );
                                            Get.offAll(
                                              () => MainPageController(),
                                              transition: Transition.fade,
                                            );
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            side: BorderSide(
                                              color: Colors.blue,
                                              width: 1,
                                            ),
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Sign Up',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
