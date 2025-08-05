import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:url_launcher/url_launcher.dart';

const String stepCountTitle = "Stepcount";
const String stepAndroidMessage = "Dear ";

const String Insurance = "Dear ,";

/// for share preference

const SP_IS_LOGIN_BOOL = 'spIsLoginBool';
const SP_ID = 'id';
const SP_API_TOKEN = 'api_token';
const SP_DEVICE_ID = 'device_id';
const SP_REMEMBERME = 'remember_me';

const SP_FCM_TOKEN = 'sp_token';
const SP_IOS_FIRST_TIME = 'isIOSFirstTime';
const SP_ENABLE_TAB = 'isEnableTab';
const SP_isTeacher = 'isTeacher';

const PROJECT_VERSION = '1.0.0';
const androidVersion = '10'; //app_version_code compare with api
const iosVersion = 1.7; //app_build_version compare with api
const appVersionName = '1.0.0';

void showToast(String msg) {
  Fluttertoast.showToast(
      msg: msg, gravity: ToastGravity.CENTER, toastLength: Toast.LENGTH_SHORT);
}

Widget showNoDataText() {
  return Center(
    child: Text(
      "",
      style: kNoDataTextStyle,
    ),
  );
}

getDirection(url) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}
