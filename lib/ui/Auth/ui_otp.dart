import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';

import '../../util/app_util.dart';
import '../../util/app_util_config.dart';
import '../../util/network_util.dart';

class Otp extends StatefulWidget {
  LoginCallBack? objLoginCallBack;
  final String? mobileNo;

  Otp({Key? key, this.objLoginCallBack, required this.mobileNo})
      : super(key: key);

  @override
  _OtpState createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  final NetworkUtil _networkUtil = NetworkUtil();
  final _formKey = GlobalKey<FormState>();
  TextEditingController txtotp1 = TextEditingController();
  TextEditingController txtotp2 = TextEditingController();
  TextEditingController txtotp3 = TextEditingController();
  TextEditingController txtotp4 = TextEditingController();

  late String _deviceId = "";

  @override
  void initState() {
    super.initState();
    UserPreferences.init();
    _deviceId = UserPreferences.getDeviceId()!;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: const Color(0xffffffff),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(
                    height: 18,
                  ),
                  Container(
                    width: 200,
                    height: 200,
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/kaqsha_logo_new.png',
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  const Text(
                    'Verification',
                    style: TextStyle(
                      fontSize: 30,
                      fontFamily: 'Ralways',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Enter your OTP ",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Ralways',
                      fontWeight: FontWeight.w600,
                      color: Colors.black38,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 28,
                  ),
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _textFieldOTP(first: true, last: false),
                            // _textFieldOTP(first: false, last: false),
                            // _textFieldOTP(first: false, last: false),
                            // _textFieldOTP(first: false, last: true),
                          ],
                        ),
                        const SizedBox(
                          height: 22,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (txtotp1.text.isEmpty &&
                                    txtotp2.text.isEmpty &&
                                    txtotp3.text.isEmpty &&
                                    txtotp4.text.isEmpty) {
                                  showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          content: Text(AppConstants.validOTP),
                                          actions: <Widget>[
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: const Padding(
                                                padding:
                                                    EdgeInsets.fromLTRB(
                                                        8, 20, 8, 8),
                                                child: Center(child: Text("OK")),
                                              ),
                                            ),
      
                                            // FlatButton(
                                            //   child: Padding(
                                            //     padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
                                            //     child: Center(child: Text("OK")),
                                            //   ),
                                            //   onPressed: () {
                                            //     Navigator.pop(context);
                                            //   },
                                            // )
                                          ],
                                        );
                                      });
                                } else {
                                  otpApiCallClicked();
                                }
                              }
                            },
                            style: ButtonStyle(
                              foregroundColor:
                                  WidgetStateProperty.all<Color>(Colors.white),
                              backgroundColor: WidgetStateProperty.all<Color>(
                                  AppColors.btnPinkColor),
                              shape: WidgetStateProperty.all<
                                  RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(14.0),
                              child: Text(
                                'Verify',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Ralways',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 18,
                  ),
                  const Text(
                    "Didn't you receive any code?",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Ralways',
                      fontWeight: FontWeight.w600,
                      color: Colors.black38,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 18,
                  ),
                  Text(
                    "Resend New Code",
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Relways',
                      fontWeight: FontWeight.w600,
                      color: AppColors.btnPinkColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _textFieldOTP({required bool first, last}) {
    return Expanded(
        child: SizedBox(
      height: 80,
      child: AspectRatio(
          aspectRatio: 1.0,
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: TextFormField(
                        controller: txtotp1,
                        autofocus: true,
                        onChanged: (value) {
                          if (value.length == 1 && last == false) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && first == false) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        showCursor: false,
                        readOnly: false,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        decoration: InputDecoration(
                          counter: const Offstage(),
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  width: 5, color: AppColors.textColor),
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  width: 5, color: AppColors.btnPinkColor),
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: TextFormField(
                        controller: txtotp2,
                        autofocus: true,
                        onChanged: (value) {
                          if (value.length == 1 && last == false) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && first == false) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        showCursor: false,
                        readOnly: false,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        decoration: InputDecoration(
                          counter: const Offstage(),
                          enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 2, color: Colors.black12),
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  width: 2, color: AppColors.btnPinkColor),
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: TextFormField(
                        controller: txtotp3,
                        autofocus: true,
                        onChanged: (value) {
                          if (value.length == 1 && last == false) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && first == false) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        showCursor: false,
                        readOnly: false,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        decoration: InputDecoration(
                          counter: const Offstage(),
                          enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 2, color: Colors.black12),
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  width: 2, color: AppColors.btnPinkColor),
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: TextFormField(
                        controller: txtotp4,
                        autofocus: true,
                        onChanged: (value) {
                          if (value.length == 1 && last == false) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && first == false) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        showCursor: false,
                        readOnly: false,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        decoration: InputDecoration(
                          counter: const Offstage(),
                          enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 2, color: Colors.black12),
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                  width: 2, color: AppColors.btnPinkColor),
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )),
    ));
  }

  Future otpApiCallClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
 
      var map = <String, dynamic>{};

      map["phone"] = widget.mobileNo;
      map["mobile_otp"] =
          txtotp1.text + txtotp2.text + txtotp3.text + txtotp4.text;
      map["device_id"] = _deviceId;

      print(map);
      print(txtotp1.text + txtotp2.text + txtotp3.text + txtotp4.text);
      try {
        showLoader(context);
        print(' API Url:----> $login');
        _networkUtil.post(Uri.parse(login), body: map).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            LoginCallBack loginApiCallBack = LoginCallBack.fromJson(res);
            if (res != null) {
              if (loginApiCallBack.success == true) {
                Navigator.pop(context);
                FirebaseAnalyticsGA4()
                    .setCurrentScreen("LoginScreen", "OTPeScreen");
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) => const LoginScreen()));
              } else {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        content: Text(AppConstants.validOTP),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Padding(
                              padding: EdgeInsets.fromLTRB(8, 20, 8, 8),
                              child: Center(child: Text("OK")),
                            ),
                          ),

                          // FlatButton(
                          //   child: Padding(
                          //     padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
                          //     child: Center(child: Text("OK")),
                          //   ),
                          //   onPressed: () {
                          //     Navigator.pop(context);
                          //   },
                          // )
                        ],
                      );
                    });
              }
            } else {
              Navigator.pop(context);
              Fluttertoast.showToast(
                  msg: loginApiCallBack.message.toString(),
                  gravity: ToastGravity.BOTTOM,
                  toastLength: Toast.LENGTH_SHORT);
            }
          } catch (es) {
            AppLog.showLog(es.toString());
            Navigator.pop(context);
          }
        });
      } catch (e) {
        Navigator.pop(context);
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

class LoginCallBack {
  bool? success;
  String? message;
  int? otp;

  LoginCallBack.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    otp = json['otp'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['otp'] = otp;
    data['message'] = message;
    // data['data'] = this.data;
    return data;
  }
}
