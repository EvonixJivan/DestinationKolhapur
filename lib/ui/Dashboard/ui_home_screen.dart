import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_sign_up.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
                child: Image.asset(
                  AppAssetsConstants.KTLogo,
                  width: SizeConfig.widthMultiplier * 48,
                  height: (SizeConfig.heightMultiplier * 7),
                ),
              ),
              Center(
                child: Image.asset(
                  AppAssetsConstants.Logo,
                  height: SizeConfig.heightMultiplier * 48,
                  width: SizeConfig.widthMultiplier * 80,
                  // width: double.infinity,
                ),
              ),
              Text(
                "Welcome to soulful Kolhapur",
                style: TextStyle(
                    color: AppColors.hometextColor,
                    fontFamily: 'seguisb',
                    fontWeight: FontWeight.w600,
                    fontSize: 24),
              ),
              const SizedBox(
                height: 10,
              ),
              // Padding(
              //   padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              //   child: Center(
              //     child: Column(
              //       children: [
              //         Text(
              //           "The premier state in sadan",
              //           style: TextStyle(
              //             color: AppColors.greyTextColor,
              //             fontFamily: 'segoe',
              //             fontSize: 16,
              //           ),
              //         ),
              //         Text(
              //           "Maratha State",
              //           style: TextStyle(
              //             color: AppColors.greyTextColor,
              //             fontFamily: 'segoe',
              //             fontSize: 16,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
      
              const SizedBox(
                height: 20,
              ),
              Container(
                width: 350,
                height: 40,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(25.0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 4,
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      )
                    ]),
                child: TextButton(
                  style: TextButton.styleFrom(
                      backgroundColor: AppColors.btnPinkColor,
                      padding: const EdgeInsets.symmetric(horizontal: 100),
                      shape: RoundedRectangleBorder(
                          side: BorderSide(color: AppColors.btnPinkColor),
                          borderRadius: BorderRadius.circular(5.0))),
                  onPressed: () {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'landingSn_login_btn_click',
                        'HomeScreen',
                        'Login button Click');
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("LoginScreen", "HomeScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'LOGIN',
                    style: TextStyle(
                        fontFamily: 'seguisb',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppColors.btnTextColor),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an Account?",
                      style: TextStyle(
                          color: AppColors.greyAccountTextColor,
                          fontFamily: 'segoe',
                          fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                            'landingSn_register_btn_click',
                            'HomeScreen',
                            'Register Here button Click');
                        FirebaseAnalyticsGA4()
                            .setCurrentScreen("SignUpScreen", "HomeScreen");
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) => const SignUp(),
                          ),
                        );
                      },
                      child: Text(
                        "Register Here",
                        style: TextStyle(
                            color: AppColors.btnPinkColor,
                            fontFamily: 'segoe',
                            fontWeight: FontWeight.w800,
                            fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'landingSn_skip_btn_click',
                        'HomeScreen',
                        'Skip button Click');
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("DashboardScreen", "HomeScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => const Dashboard(),
                      ),
                    );
                  },
                  child: Text(
                    "SKIP",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColors.btnPinkColor,
                        fontFamily: 'segoe',
                        fontWeight: FontWeight.w800,
                        fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
