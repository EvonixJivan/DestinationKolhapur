import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/model/appInfoModel.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/ui/Dashboard/ui_home_screen.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isLogin = true;
  late LoginCallBackModelOTP _users;
  late AppInfoModel appInfoModel;

  _getUserModelDataFromSP() async {
    UserPreferences.init();
    setState(() {
      try {
        _isLogin = UserPreferences.getUserLogin()!;
        print('G1--->');

        _isLogin
            ? AppLog.showLog("Is Login True")
            : AppLog.showLog("Is Login false");
        Map<String, dynamic> map =
            json.decode(UserPreferences.getUserModelData()!);
        print('Map = $map');
        var rememberMe = UserPreferences.getRememberMe();
        print('G1--->$rememberMe');
        _users = LoginCallBackModelOTP.fromJson(map);
        if (_isLogin && rememberMe == true) {
          FirebaseAnalyticsGA4().setCurrentScreen("HomeScreen", "SplashScreen");
        }
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (BuildContext context) => const HomeScreen()));
      } catch (e) {
        print(e.toString());
      }
    });
  }

  @override
  void initState() {
    super.initState();
    UserPreferences.init();
    print("G1---->111111");
    getDataFromSP();
    // apiCallForAppInfo();
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 60, 0, 0),
              child: Image.asset(
                AppAssetsConstants.KTLogo,
                width: SizeConfig.widthMultiplier * 48,
                height: (SizeConfig.heightMultiplier * 7),
              ),
            ),
            Center(
              child: Image.asset(
                AppAssetsConstants.Logo,
                width: SizeConfig.widthMultiplier * 80,
                height: SizeConfig.heightMultiplier * 55,
                // width: double.infinity,
              ),
            ),
            Text(
              "Welcome to soulful Kolhapur",
              style: TextStyle(
                  color: AppColors.textColor,
                  fontFamily: 'seguisb',
                  fontSize: 17),
            ),
            const SizedBox(
              height: 40,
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
                    shape: RoundedRectangleBorder(
                        side: BorderSide(color: AppColors.btnPinkColor),
                        borderRadius: BorderRadius.circular(5.0))),
                onPressed: () {
                  // checkLogin();
                  apiCallForAppInfo();
                },
                child: Text(
                  'GET STARTED',
                  style: TextStyle(
                      fontFamily: 'seguisb',
                      fontSize: 14,
                      color: AppColors.btnTextColor),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  checkLogin() {
    var rememberMe = UserPreferences.getRememberMe();
    print('G1--->$rememberMe');
    if (UserPreferences.getUserLogin() == true && rememberMe == true) {
      FirebaseAnalyticsGA4().setCurrentScreen("Dashboard", "SplashScreen");
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const Dashboard()));
    } else {
      FirebaseAnalyticsGA4().setCurrentScreen("HomeScreen", "SplashScreen");
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const HomeScreen()));
    }
  }

  checkUpdateVersion(AppInfoModel appInfoModel) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    print("G1--->$version");
    print("G1--->${appInfoModel.data.android_app_version}");

    if (Platform.isIOS) {
      if (appInfoModel.data.ios_app_version != version) {
        _updateDialog("New update available.\nPlease download the updated app.",
            appInfoModel.data.ios_app_url);
      } else {
        checkLogin();
      }
    } else {
      if (appInfoModel.data.android_app_version != version) {
        _updateDialog("New update available.\nPlease download the updated app.",
            appInfoModel.data.android_app_url);
      } else {
        checkLogin();
      }
    }
  }

  Future setTimerForNextScreen() async {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => const HomeScreen()));
  }

  Future<void> initSharedpreferance() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    _isLogin = preferences.getBool("Logged_IN")!;
  }

  Future getDataFromSP() async {
    UserPreferences.init();
    try {
      Map<String, dynamic> map =
          json.decode(UserPreferences.getUserModelData()!);
      print('Map = $map');
      _users = LoginCallBackModelOTP.fromJson(map);
    } catch (e) {
      print(e.toString());
    }
  }

  Future apiCallForAppInfo() async {
    setState(() {
      showLoader(context);
    });

    var url = Uri.parse(appInfo); // final List<EventList> data;
    var platform = '';
    if (Platform.isAndroid) {
      platform = 'android';
    } else {
      platform = 'ios';
    }
    try {
      var response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode({
            "platform": platform,
          }));
      print(response.statusCode);
//      isLoading = false;

      if (200 == response.statusCode) {
        final jsonResponse = json.decode(response.body.toString());
        AppInfoModel model = AppInfoModel.fromJson(jsonResponse);
        appInfoData = model;
        print(model.data.android_app_url.toString());
        Navigator.pop(context);
        checkUpdateVersion(model);
        FirebaseAnalyticsGA4().setCurrentScreen("SplashScreen", "SplashScreen");
      } else if (500 == response.statusCode) {
        Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
        // showToast("Mobile Number Not Verified or OTP not correct");
        showToast("Something went wrong, Please try again");
      } else {
        //  isLoading = false;
        Navigator.pop(context);
        showToast("Something went wrong, Please try again");
      }
    } catch (e) {
      // isLoading = false;
      print(e);
    }
  }

  _updateDialog(String msg, String appLink) async {
    try {
      showCupertinoDialog(
          context: context,
          builder: (BuildContext context) {
            return Theme(
              data: ThemeData(dialogTheme: const DialogThemeData(backgroundColor: Colors.white)),
              child: CupertinoAlertDialog(
                title: const Text(
                  'Destination Kolhapur',
                ),
                content: Text(
                  msg,
                ),
                actions: <Widget>[
                  CupertinoDialogAction(
                    child: const Text('Skip'),
                    onPressed: () async {
                      Navigator.pop(context);
                      checkLogin();
                    },
                  ),
                  CupertinoDialogAction(
                    child: const Text('Update'),
                    onPressed: () async {
                      print("Applink: $appLink");
                      var url = appLink;
                      if (await canLaunch(url)) {
                        await launch(url);
                      } else {
                        // can't launch url, there is some error
                        throw "Could not launch $url";
                      }
                    },
                  ),
                ],
              ),
            );
          });
    } catch (e) {
      print('Exception - app_menu_screen.dart - exitAppDialog(): $e');
    }
  }
}
