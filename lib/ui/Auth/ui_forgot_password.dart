import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({Key? key}) : super(key: key);

  @override
  _ForgotPasswordState createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final NetworkUtil _networkUtil = NetworkUtil();
  var txt_mobile = TextEditingController();
  var txt_email = TextEditingController();
  var txt_phone = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  late LoginCallBackModel dashboardDetailsCallBack;
  var email;
  late String _deviceId = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // UserPreferences.init();
    // _deviceId = UserPreferences.getDeviceId()!;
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
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(FontAwesomeIcons.chevronLeft,
                          color: AppColors.hometextColor, size: 18),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(50, 0, 0, 0),
                      child: Center(
                        child: Image.asset(
                          AppAssetsConstants.KTLogo,
                          width: SizeConfig.widthMultiplier * 48,
                          height: (SizeConfig.heightMultiplier * 7),
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(
                  thickness: 5,
                  color: AppColors.btnPinkColor,
                ),
                const SizedBox(
                  height: 40,
                ),
      
                Text(
                  'Forgot Password ?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.textColor,
                      fontFamily: 'segoe-ui',
                      fontWeight: FontWeight.w600,
                      fontSize: 22),
                ),
                Image.asset(
                  AppAssetsConstants.user,
                  width: SizeConfig.widthMultiplier * 100,
                  height: (SizeConfig.heightMultiplier * 20),
                ),
                const SizedBox(
                  height: 30,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 50, right: 50, top: 0, bottom: 0),
                  child: Text(
                    'Enter the email address associated with your account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColors.textColor,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        fontSize: 20),
                  ),
                ),
                // Padding(
                //   padding:
                //       const EdgeInsets.only(left: 50, right: 50, top: 20, bottom: 0),
                //   child: Text(
                //     'We will email you a link to reset your password',
                //     textAlign: TextAlign.center,
                //     style: TextStyle(
                //         color: AppColors.textGray,
                //         fontFamily: 'segoe-ui',
                //         fontWeight: FontWeight.w400,),
                //   ),
                // ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'We will email you a link to reset',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textGray,
                    fontFamily: 'segoe-ui',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  'your password',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textGray,
                    fontFamily: 'segoe-ui',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 35,
                ),
                Container(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 50, right: 50, top: 20, bottom: 0),
                    child: TextFormField(
                      controller: txt_email,
                      textAlign: TextAlign.center,
      
                      validator: (value) {
                        if (value!.isEmpty ||
                            !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                      style: const TextStyle(
                          color: Colors.black,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w400,
                          fontSize: 14),
                      decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0),
                          hintText: "Enter Email address",
                          labelStyle: TextStyle(
                            color: AppColors.textGray,
                          ),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          border: const UnderlineInputBorder()),
                      keyboardType: TextInputType.emailAddress,
                      //    obscureText: true,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 50,
                ),
                Container(
                  height: 45,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(20.0),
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
                        padding: const EdgeInsets.symmetric(horizontal: 70),
                        shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColors.btnPinkColor),
                            borderRadius: BorderRadius.circular(5.0))),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                            'forgotpwdSn_sendemil_btn_click',
                            'ForgotPasswordScreen',
                            'ForgotPasswordScreen Send Mail Button Click');
                        forgotPasswordAPI();
                        print("successful");
                        return;
                      } else {
                        print("UnSuccessfull");
                      }
                    },
                    child: Text(
                      'SEND MAIL',
                      style: TextStyle(
                          fontFamily: 'segoe-ui',
                          fontSize: 14,
                          color: AppColors.btnTextColor),
                    ),
                  ),
                ),
                // SizedBox(
                //   height: 20,
                // ),
                // TextButton(
                //   onPressed: () => {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //           builder: (context) => VerifyUser()),
                //     ),
                //   },
                //   child:Text(
                //     'Reset Password using OTP',
                //     textAlign: TextAlign.right,
                //     style: TextStyle(
                //         decoration: TextDecoration.underline,
                //         color: AppColors.hometextColor,
                //         fontFamily: 'segoe-ui',
                //         fontWeight: FontWeight.w600,
                //         fontSize: 14),
                //   ),
                //
                // ),
                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future forgotPasswordAPI() async {
    if (_formKey.currentState!.validate()) {
      bool isOnline = await hasInternetConnection();
 if (isOnline) {
        _formKey.currentState!.save();

        var map = <String, dynamic>{};
        map["email"] = txt_email.text;
        map["device_id"] = _deviceId;
        print(map);
        try {
          showLoader(context);
          _networkUtil
              .post(Uri.parse(forgot_password), body: map)
              .then((dynamic res) {
            dashboardDetailsCallBack = LoginCallBackModel.fromJson(res);
            if (dashboardDetailsCallBack.result == true) {
              Navigator.pop(context);
              Fluttertoast.showToast(
                msg: dashboardDetailsCallBack.message.toString(),
                gravity: ToastGravity.CENTER,
                toastLength: Toast.LENGTH_SHORT,
              );
              Navigator.pop(context);
              // Navigator.of(context).push(MaterialPageRoute(
              //     builder: (context) => VerifyUser(
              //           email: txt_email.text,
              //         )));

              // Navigator.of(context).push(MaterialPageRoute(
              //     builder: (context) => VerifyUser(
              //         email: txt_email.text)
              // )
              // );
            } else {
              Navigator.pop(context);
              Fluttertoast.showToast(
                msg: dashboardDetailsCallBack.message.toString(),
                gravity: ToastGravity.CENTER,
                toastLength: Toast.LENGTH_SHORT,
              );
              print("False");
            }
          });
        } catch (e) {
          Navigator.pop(context);
          Fluttertoast.showToast(
            msg: dashboardDetailsCallBack.message.toString(),
            gravity: ToastGravity.CENTER,
            toastLength: Toast.LENGTH_SHORT,
          );
        }
      } else {
        Navigator.pop(context);
        Fluttertoast.showToast(
          msg: 'No Internet',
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
