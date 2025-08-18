import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_using_phone_no.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../util/app_util_config.dart';
import '../../util/loader.dart';
import '../../util/network_util.dart';
import '../../util/user_preferences.dart';

class PhoneNoVerifyOTP extends StatefulWidget {
  final String phone;

  const PhoneNoVerifyOTP({Key? key, required this.phone}) : super(key: key);

  @override
  _PhoneNoVerifyOTPState createState() => _PhoneNoVerifyOTPState();
}

class _PhoneNoVerifyOTPState extends State<PhoneNoVerifyOTP> {
  OtpFieldController otpController = OtpFieldController();
  TextEditingController txtotp1 = TextEditingController();
  TextEditingController txtotp2 = TextEditingController();
  TextEditingController txtotp3 = TextEditingController();
  TextEditingController txtotp4 = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final NetworkUtil _networkUtil = NetworkUtil();
  Client client = Client();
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                        child: Icon(
                          Icons.arrow_back_ios,
                          size: 20,
                          color: AppColors.btnPinkColor,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        AppAssetsConstants.KTLogo,
                        width: SizeConfig.widthMultiplier * 48,
                        height: (SizeConfig.heightMultiplier * 7),
                      ),
                    ),
                    const SizedBox(
                      width: 30,
                    )
                  ],
                ),
                Divider(
                  thickness: 5,
                  color: AppColors.btnPinkColor,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Verify OTP',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.textColor,
                      fontFamily: 'seguisb',
                      fontWeight: FontWeight.w600,
                      fontSize: 20),
                ),
                const SizedBox(
                  height: 20,
                ),
                Image.asset(
                  AppAssetsConstants.OTPImg,
                  width: SizeConfig.widthMultiplier * 100,
                  height: (SizeConfig.heightMultiplier * 22),
                ),
                const SizedBox(
                  height: 30,
                ),
                Text(
                  'Verification code',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.textVerificationCode,
                      fontFamily: 'seguisb',
                      fontWeight: FontWeight.w600,
                      fontSize: 24),
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 20, right: 20, top: 0, bottom: 0),
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          'We have sent a verification code on your',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: AppColors.textPhonescreen,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 14),
                        ),
                        Text(
                          'registered mobile number',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: AppColors.textPhonescreen,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                'verifyotpSn_edit_icon_click',
                                'VerifyOTPScreen',
                                'VerifyOTPScreen Sigin Up Button Click');
                            Navigator.pop(context, const PhoneNoLoginScreen());
                          },
                          child: Text(
                            widget.phone,
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textMobileColor,
                            ),
                          ),
                        ),
                        // Padding(
                        //   padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                        //   child: Icon(
                        //     Icons.edit,
                        //     size: 20,
                        //     color: AppColors.btnPinkColor,
                        //   ),
                        // ),
                        // Icon(Icons.,
                        //   size: 20,
                        //   color: AppColors.btnPinkColor,),
                      ],
                    ),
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
                const SizedBox(
                  height: 20,
                ),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  width: 350,
                  height: 40,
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
                      // HomeScreen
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
                          FirebaseAnalyticsGA4().sendAnalyticsEvent(
                              'verifyotpSn_submit_btn_click',
                              'VerifyOTPScreen',
                              'VerifyOTPScreen Submit Button Click');
                          getInterestData();
                        }
                        return;
                      }
                    },
                    child: Text(
                      'SUBMIT',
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
    map["phone"] = widget.phone;
    map["device_id"] = _deviceId;

    print("map($map)");
    try {
      showLoader(context);
      _networkUtil
          .post(Uri.parse(verifyotp), body: map)
          .then((dynamic res) async {
        //Navigator.pop(context);
        print("hascode+ $hashCode");
        try {
          AppLog.showLog(res.toString());
          print("$res");

          LoginCallBackModelOTP registerApiCallBack =
              LoginCallBackModelOTP.fromJson(res);
          print("reposne${registerApiCallBack.message}");

          if (registerApiCallBack.success == true) {
            UserPreferences.setUserModelData(registerApiCallBack);
            UserPreferences.setDeviceId(_deviceId);
            Map<String, dynamic> map =
                json.decode(UserPreferences.getUserModelData()!);
            print('Map = $map');
            UserPreferences.setUserLogin(true);
            SharedPreferences preferences =
                await SharedPreferences.getInstance();
            preferences.setBool("Logged_IN", true);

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
                    FirebaseAnalyticsGA4().setCurrentScreen(
                        "DashboardScreen", "PhoneNoOTPScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Dashboard()),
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

  Future getInterestData() async {
    showLoader(context);
    var url = Uri.parse(verifyotp); // final List<EventList> data;
    try {
      var response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode({
            "phone": widget.phone,
            "otp": txtotp1.text + txtotp2.text + txtotp3.text + txtotp4.text,
          }));
      print(response.statusCode);
//      isLoading = false;

      if (200 == response.statusCode) {
        final jsonResponse = json.decode(response.body.toString());
        LoginCallBackModelOTP model =
            LoginCallBackModelOTP.fromJson(jsonResponse);
        Navigator.pop(context);
        // showToast("Loggedin Successfully");
        UserPreferences.setUserModelData(model);
        Map<String, dynamic> map =
            json.decode(UserPreferences.getUserModelData()!);
        print('Map---- = $map');
        UserPreferences.setUserLogin(true);
           var isLogin = UserPreferences.getUserLogin()!;
               print("G1----_isLogin-->$isLogin");

        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setBool("Logged_IN", true);
        FirebaseAnalyticsGA4()
            .setCurrentScreen("DashboardScreen", "PhoneNoOTPScreen");
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (BuildContext context) => const Dashboard()));
      } else if (500 == response.statusCode) {
        Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
        showToast("Mobile number not verified or OTP not correct");
      } else {
        //  isLoading = false;
        return showToast("Oops!,Please try again later");
      }
    } catch (e) {
      // isLoading = false;
      print(e);
    }
  }
}
