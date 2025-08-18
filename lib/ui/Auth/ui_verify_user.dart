import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

import '../../model/model_register.dart';
import '../../util/app_util_config.dart';
import '../../util/network_util.dart';
import '../../util/user_preferences.dart';

class VerifyUser extends StatefulWidget {
  final String email;

  const VerifyUser({Key? key, required this.email}) : super(key: key);

  @override
  _VerifyUserState createState() => _VerifyUserState();
}

class _VerifyUserState extends State<VerifyUser> {
  OtpFieldController otpController = OtpFieldController();
  final NetworkUtil _networkUtil = NetworkUtil();
  final _formKey = GlobalKey<FormState>();
  TextEditingController txtotp1 = TextEditingController();
  TextEditingController txtotp2 = TextEditingController();
  TextEditingController txtotp3 = TextEditingController();
  TextEditingController txtotp4 = TextEditingController();
  late String _deviceId = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    UserPreferences.init();
    _deviceId = UserPreferences.getDeviceId()!;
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
                Center(
                  child: Image.asset(
                    AppAssetsConstants.KTLogo,
                    width: SizeConfig.widthMultiplier * 48,
                    height: (SizeConfig.heightMultiplier * 7),
                  ),
                ),
                Divider(
                  thickness: 5,
                  color: AppColors.btnPinkColor,
                ),
                const SizedBox(
                  height: 40,
                ),
                TextButton(
                  onPressed: () {
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("LoginScreen", "VerifyUserScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  child: Text(
                    'Verify User',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColors.textColor,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        fontSize: 22),
                  ),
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
                    'Enter the verification code we just send you on your email address.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColors.textColor,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        fontSize: 20),
                  ),
                ),
                const SizedBox(
                  height: 35,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 50, left: 50),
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
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                                if (value.isEmpty) {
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
                                        width: 2,
                                        color: AppColors.greyAccountTextColor),
                                    borderRadius: BorderRadius.circular(12)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2, color: AppColors.check_purpul),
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
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                                if (value.isEmpty) {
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
                                        width: 2,
                                        color: AppColors.greyAccountTextColor),
                                    borderRadius: BorderRadius.circular(12)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2, color: AppColors.check_purpul),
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
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                                if (value.isEmpty) {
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
                                        width: 2,
                                        color: AppColors.greyAccountTextColor),
                                    borderRadius: BorderRadius.circular(12)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2, color: AppColors.check_purpul),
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
                                if (value.length == 1) {
                                  FocusScope.of(context).nextFocus();
                                }
                                if (value.isEmpty) {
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
                                        width: 2,
                                        color: AppColors.greyAccountTextColor),
                                    borderRadius: BorderRadius.circular(12)),
                                focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 2, color: AppColors.check_purpul),
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Padding(
                //         padding: const EdgeInsets.only(
                //             top: 0, right: 50, left: 50, bottom: 0),
                //         child: OTPTextField(
                //             controller: otpController,
                //             length: 4,
                //             width: MediaQuery.of(context).size.width,
                //             textFieldAlignment: MainAxisAlignment.spaceAround,
                //             fieldWidth: 50,
                //             fieldStyle: FieldStyle.underline,
                //             outlineBorderRadius: 15,
                //             style: TextStyle(
                //                 color: AppColors.TextBlue,
                //                 fontFamily: 'segoe-ui',
                //                 fontWeight: FontWeight.w800,
                //                 fontSize: 20),
                //             onChanged: (pin) {
                //               print("Changed: " + pin);
                //             },
                //             onCompleted: (pin) {
                //               print("Completed: " + pin);
                //             }),
                //       ),
                const SizedBox(
                  height: 0,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: 0, right: 50, left: 50, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        child: Text(
                          'Resend Code',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              decoration: TextDecoration.underline,
                              color: AppColors.TextBlue,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 14),
                        ),
                        onPressed: () {
                          resendoTP();
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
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
                        if (txtotp1.text.isEmpty) {
                          showToast('Please enter valid OTP');
                        } else if (txtotp2.text.isEmpty)
                          showToast('Please enter valid OTP');
                        else if (txtotp3.text.isEmpty)
                          showToast('Please enter valid OTP');
                        else if (txtotp4.text.isEmpty)
                          showToast('Please enter valid OTP');
                        else {
                          btnForgotPassword();
                        }
                        return;
                      }
                    },
                    child: Text(
                      'VERIFY USER',
                      style: TextStyle(
                          fontFamily: 'segoe-ui',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.btnTextColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future btnForgotPassword() async {
    await UserPreferences.init();

    var map = <String, dynamic>{};

    map["otp"] = txtotp1.text + txtotp2.text + txtotp3.text + txtotp4.text;
    map["email"] = widget.email;
    map["device_id"] = _deviceId;

    //   map["phone"] = '5555555555';

    print("map($map)");
    try {
      showLoader(context);
      _networkUtil
          .post(Uri.parse(forgot_password), body: map)
          .then((dynamic res) {
        //Navigator.pop(context);
        print("");
        try {
          AppLog.showLog(res.toString());
          RegisterCallBack registerApiCallBack = RegisterCallBack.fromJson(res);
          if (registerApiCallBack.success == true) {
            Navigator.pop(context);
            Alert(
              context: context,
              type: AlertType.success,
              desc: registerApiCallBack.message,
              buttons: [
                DialogButton(
                  color: AppColors.btnPinkColor,
                  child: Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      backgroundColor: AppColors.btnPinkColor,
                    ),
                  ),
                  onPressed: () {
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("LoginScreen", "VerifyUserScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                )
              ],
            ).show();
            // Fluttertoast.showToast(
            //   msg: 'dhdhhdh',
            //   gravity: ToastGravity.CENTER,
            //   toastLength: Toast.LENGTH_SHORT,
            // );
          } else {
            Navigator.pop(context);
            Alert(
              context: context, type: AlertType.error,
              //title: "Scuess",
              desc: registerApiCallBack.message,
              buttons: [
                DialogButton(
                  color: AppColors.btnPinkColor,
                  child: Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      backgroundColor: AppColors.btnPinkColor,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ).show();
          }
        } catch (es) {
          AppLog.showLog(es.toString());
          Navigator.pop(context);
        }
      });
    } catch (e) {
      Navigator.pop(context);
    }
  }

  Future resendoTP() async {
    await UserPreferences.init();

    var map = <String, dynamic>{};

    map["email"] = widget.email;
    map["device_id"] = _deviceId;

    print("map Listt ---------> ($map)");
    try {
      showLoader(context);
      _networkUtil
          .post(Uri.parse(forgot_password), body: map)
          .then((dynamic res) {
        //Navigator.pop(context);
        print("");
        try {
          AppLog.showLog(res.toString());
          RegisterCallBack registerApiCallBack = RegisterCallBack.fromJson(res);
          if (registerApiCallBack.success == true) {
            Navigator.pop(context);
            Alert(
              context: context,
              type: AlertType.success,
              desc: registerApiCallBack.message,
              buttons: [
                DialogButton(
                  color: AppColors.btnPinkColor,
                  child: Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      backgroundColor: AppColors.btnPinkColor,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ).show();
            // Fluttertoast.showToast(
            //   msg: 'dhdhhdh',
            //   gravity: ToastGravity.CENTER,
            //   toastLength: Toast.LENGTH_SHORT,
            // );
          } else {
            Navigator.pop(context);
            Alert(
              context: context, type: AlertType.error,
              //title: "Scuess",
              desc: registerApiCallBack.message,
              buttons: [
                DialogButton(
                  color: AppColors.btnPinkColor,
                  child: Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      backgroundColor: AppColors.btnPinkColor,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ).show();
          }
        } catch (es) {
          AppLog.showLog(es.toString());
          Navigator.pop(context);
        }
      });
    } catch (e) {
      Navigator.pop(context);
    }
  }
}
