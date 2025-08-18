import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_phone_no_verify_otp.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_sign_up.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

import '../../util/app_util_config.dart';
import '../../util/network_util.dart';

class PhoneNoLoginScreen extends StatefulWidget {
  const PhoneNoLoginScreen({Key? key}) : super(key: key);

  @override
  _PhoneNoLoginScreenState createState() => _PhoneNoLoginScreenState();
}

class _PhoneNoLoginScreenState extends State<PhoneNoLoginScreen> {
  TextEditingController txtMobileNo = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final NetworkUtil _networkUtil = NetworkUtil();
  late LoginCallBackModel dashboardDetailsCallBack;
  late String _deviceId = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _getDeviceId();
  }

  void _getDeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      var iosDeviceInfo = await deviceInfo.iosInfo;
      _deviceId = iosDeviceInfo.identifierForVendor!; // unique ID on iOS
    } else if (Platform.isAndroid) {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      _deviceId = androidInfo.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent, // Detect taps on empty areas
    onTap: () {
      FocusScope.of(context).unfocus(); // ✅ Hide Keyboard
    },
      child: SafeArea(
        top: false,
        bottom: true,
        child: Scaffold(
          body: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Stack(alignment: Alignment.center, children: <Widget>[
                    Image.asset(
                      AppAssetsConstants.loginBackImg,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: const Icon(FontAwesomeIcons.chevronLeft,
                            color: Colors.white, size: 18),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    // RichText(
                    //   text: new TextSpan(
                    //     children: <TextSpan>[
                    //       new TextSpan(
                    //           text: 'Destination',
                    //           style: new TextStyle(
                    //             color: Colors.white,
                    //             fontFamily: 'segoepr',
                    //             fontSize: 24,
                    //           )),
                    //       new TextSpan(
                    //           text: 'Kolhapur',
                    //           style: new TextStyle(
                    //             color: AppColors.TextHeritageTrail,
                    //             fontFamily: 'segoe-ui',
                    //             fontSize: 12,
                    //           )),
                    //     ],
                    //   ),
                    // ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
                      child: Image.asset(
                        AppAssetsConstants.WhiteKTLogo,
                        width: SizeConfig.widthMultiplier * 48,
                        height: (SizeConfig.heightMultiplier * 7),
                      ),
                    ),
                  ]),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 20, 15, 30),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.TabColor,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(50.0),
                        ),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(4, 5, 0, 5),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  //backgroundColor: AppColors.btnTextColor,
                                  padding: const EdgeInsets.symmetric(horizontal: 35),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(50.0))),
                              onPressed: () {
                                FirebaseAnalyticsGA4().setCurrentScreen(
                                    "LoginScreen", "LoginPhoneScreen");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        const LoginScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Email Address',
                                style: TextStyle(
                                    fontFamily: 'seguisb',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: AppColors.btnPinkColor),
                              ),
                            ),
                          ),
        
                          const Expanded(child: Text('')),
                          // Divider(
                          //     height: 20,
                          //     thickness: 5,
                          //     indent: 20,
                          //     endIndent: 0,
                          //     color: Colors.red,
                          //   ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor: AppColors.btnTextColor,
                                  padding: const EdgeInsets.symmetric(horizontal: 25),
                                  shape: RoundedRectangleBorder(
                                      side:
                                          BorderSide(color: AppColors.btnTextColor),
                                      borderRadius: BorderRadius.circular(50.0))),
                              onPressed: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (BuildContext context) =>
                                //         PhoneNoLoginScreen(),
                                //   ),
                                // );
                              },
                              child: Text(
                                'Phone Number',
                                style: TextStyle(
                                    fontFamily: 'seguisb',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: AppColors.btnPinkColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
                    child: Row(
                      children: [
                        Text(
                          "Login",
                          style: TextStyle(
                            fontFamily: 'seguisb',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                    child: Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, Welcome back to our account',
                            style: TextStyle(
                              fontFamily: 'seguisb',
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              color: AppColors.welcomeText,
                            ),
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          Row(
                            children: [
                              Text(
                                'Phone Number',
                                style: TextStyle(
                                  fontFamily: 'seguisb',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: AppColors.greyAccountTextColor1,
                                ),
                              ),
                              Text(
                                ' *',
                                style: TextStyle(
                                  fontFamily: 'seguisb',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: AppColors.btnPinkColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Card(
                            margin: const EdgeInsets.only(left: 0, right: 0),
                            shape: RoundedRectangleBorder(
                              //side: new  BorderSide(color: Colors.black),
                              borderRadius: BorderRadius.circular(50),
                              side: BorderSide(color: AppColors.borderColor),
                            ),
                            elevation: 8,
                            color: AppColors.TabColor,
                            //shadowColor: Colors.grey,
        
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(4, 0, 0, 0),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const Padding(
                                      padding:
                                          EdgeInsets.fromLTRB(10, 0, 0, 0),
                                      child: Text(
                                        '+91',
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'seguisb',
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey),
                                      ),
                                    ),
                                    const Text(''),
                                    const SizedBox(
                                        height: 35,
                                        child: VerticalDivider(color: Colors.grey)),
                                    Expanded(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                        child: TextFormField(
                                          controller: txtMobileNo,
                                          keyboardType: TextInputType.number,
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return 'Please enter mobile no';
                                            } else if (value.length < 10 ||
                                                value.length > 15) {
                                              return 'Please enter valid mobile no';
                                            }
                                            return null;
                                          },
                                          textInputAction: TextInputAction.next,
                                          maxLength: 10,
                                          decoration: InputDecoration(
                                            counterText: "",
                                            border: InputBorder.none,
                                            hintText: "Enter your mobile number",
                                            labelStyle: TextStyle(
                                              fontFamily: 'seguisb',
                                              fontSize: 14,
                                              color: AppColors.textMobileColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                          const EdgeInsets.fromLTRB(0, 0, 20, 0),
                                      child: Icon(
                                        Icons.check_circle,
                                        size: 30,
                                        color: AppColors.greenTickColor,
                                      ),
                                    )
                                  ]),
                            ),
                          ),
                          const SizedBox(
                            height: 45,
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
                                      side:
                                          BorderSide(color: AppColors.btnPinkColor),
                                      borderRadius: BorderRadius.circular(5.0))),
                              onPressed: () {
                                loginApi();
                              },
                              child: Row(
                                children: [
                                  Text(
                                    'REQUEST',
                                    style: TextStyle(
                                        fontFamily: 'seguisb',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                        color: AppColors.btnTextColor),
                                  ),
                                  Text(
                                    ' OTP',
                                    style: TextStyle(
                                        fontFamily: 'seguisb',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                        color: AppColors.btnTextColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Create a new account?",
                                  style: TextStyle(
                                      color: AppColors.greyAccountTextColor,
                                      fontFamily: 'segoe',
                                      fontSize: 14),
                                ),
                                TextButton(
                                  onPressed: () {
                                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                        'loginphoneSn_signup_btn_click',
                                        'LoginPhoneNoScreen',
                                        'LoginPhoneNoScreen Sigin Up Button Click');
                                    FirebaseAnalyticsGA4().setCurrentScreen(
                                        "SignUpScreen", "LoginPhoneScreen");
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (BuildContext context) => const SignUp(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "Sign Up",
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
                          const SizedBox(
                            height: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

 Future loginApi() async {

    bool isOnline = await hasInternetConnection();
print("G1---isOnline---->$isOnline");
  if (_formKey.currentState!.validate()) {
    FirebaseAnalyticsGA4().sendAnalyticsEvent(
        'loginphoneSn_requestotp_btn_click',
        'LoginPhoneNoScreen',
        'LoginPhoneNoScreen Request OTP Button Click');

    if (isOnline) { // ✅ call API only if online
      _formKey.currentState!.save();

      var map = <String, dynamic>{};
      map["phone"] = txtMobileNo.text;
      map["device_id"] = _deviceId;

      print(map);
      try {
        showLoader(context);
        _networkUtil.post(Uri.parse(login), body: map).then((dynamic res) {
          print(res);
          dashboardDetailsCallBack = LoginCallBackModel.fromJson(res);
          Navigator.pop(context);
          if (dashboardDetailsCallBack.result == true) {
            Fluttertoast.showToast(
              msg: "OTP sent successfully",
              gravity: ToastGravity.CENTER,
              toastLength: Toast.LENGTH_SHORT,
            );
            FirebaseAnalyticsGA4().setCurrentScreen(
                "PhoneNoVerifyOTPScreen", "LoginPhoneScreen");
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (BuildContext context) =>
                    PhoneNoVerifyOTP(phone: txtMobileNo.text),
              ),
            );
          } else {
            Fluttertoast.showToast(
              msg: dashboardDetailsCallBack.message.toString(),
              gravity: ToastGravity.CENTER,
              toastLength: Toast.LENGTH_SHORT,
            );
          }
        });
      } catch (e) {
        Navigator.pop(context);
        Fluttertoast.showToast(
          msg: "Something went wrong. Please try again.",
          gravity: ToastGravity.CENTER,
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } else { 
      // ✅ show No Internet when offline
      Fluttertoast.showToast(
        msg: 'No Internet Connection',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );

    }
  }
}

}

class LoginCallBackModel {
  bool? result;
  String? message;

  LoginCallBackModel(this.result, this.message);

  LoginCallBackModel.fromJson(Map<String, dynamic> json) {
    result = json['success'];
    message = json['message'];
//    appointment_list = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = result;
    data['message'] = message;
    //  data['data'] = this.appointment_list;
    return data;
  }
}
