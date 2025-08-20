import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:email_validator/email_validator.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;


import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kolhapur_tourism/model/model_user.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_forgot_password.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';

import 'package:kolhapur_tourism/ui/Auth/ui_login_using_phone_no.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_sign_up.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../util/app_util_config.dart';
import '../../util/network_util.dart';
import '../../util/user_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool rememberMe = true;
  bool isLogin = false;
  final NetworkUtil _networkUtil = NetworkUtil();
  int isButtonPressed = 0;
  var selectedCardValue;
  bool checked = false;
  late UserModelCallBack dashboardDetailsCallBack;
  late String _deviceId;
  bool _obscurePassword = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UserPreferences.setRememberMe(true);

    _getDeviceId();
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
                  padding: const EdgeInsets.fromLTRB(30, 20, 20, 30),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.TabColor,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(25.0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(4, 0, 5, 5),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                          color: AppColors.btnTextColor),
                                      borderRadius: BorderRadius.circular(50.0))),
                              onPressed: () {
                                checked = false;
                                //  FirebaseAnalyticsGA4().setCurrentScreen(
                                //     "LoginEamilScreen", "LoginScreenScreen");
                                // Navigator.pushReplacement(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (BuildContext context) =>
                                //         LoginScreen(),
                                //   ),
                                // );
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
                        ),
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(4, 5, 5, 5),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  // backgroundColor:
                                  //     checked ? AppColors.TabColor : Colors.white,
                                  shape: RoundedRectangleBorder(
                                      // side: BorderSide(
                                      //     color: AppColors.btnTextColor),
                                      borderRadius: BorderRadius.circular(50.0))),
                              onPressed: () {
                                checked = false;
                                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                    'loginSn_phoneno_btn_click',
                                    'LoginScreen',
                                    'Phone Number button Click');
                                FirebaseAnalyticsGA4().setCurrentScreen(
                                    "LoginEmailScreen", "LoginScreen");
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        const PhoneNoLoginScreen(),
                                  ),
                                );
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
                        Container(
                          child: TextFormField(
                            controller: emailController,
                            validator: (value) {
                              if (value!.isEmpty ||
                                  !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                      .hasMatch(value)) {
                                return 'Please enter a email';
                              }
                              return null;
                            },
                            style: TextStyle(
                              color: AppColors.greyAccountTextColor1,
                              fontFamily: 'seguisb',
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                                labelText: "Email address *",
                                labelStyle: TextStyle(
                                  color: AppColors.greyAccountTextColor1,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.greyAccountTextColor1),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.greyAccountTextColor1),
                                ),
                                border: const UnderlineInputBorder()),
                            keyboardType: TextInputType.emailAddress,
                            obscureText: false,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          child: TextFormField(
                            controller: passwordController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter a password';
                              }
                              return null;
                            },
                            style: TextStyle(
                              color: AppColors.greyAccountTextColor1,
                              fontFamily: 'seguisb',
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              labelText: "Password *",
                              labelStyle: TextStyle(
                                color: AppColors.greyAccountTextColor1,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: AppColors.greyAccountTextColor1),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: AppColors.greyAccountTextColor1),
                              ),
                              border: const UnderlineInputBorder(),
      
                              // 👁 Add suffix icon for visibility toggle
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: AppColors.greyAccountTextColor1,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                            keyboardType: TextInputType.text,
                            obscureText: _obscurePassword,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                  side: const BorderSide(
                                    color: Colors.grey,
                                    width: 1.5,
                                  ),
                                  activeColor: Colors.grey.shade400,
                                  checkColor: AppColors.purpleForgTextColor1,
                                  value: rememberMe,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      // print("G1--->$rememberMe && $value");
                                      rememberMe = value!;
                                      UserPreferences.setRememberMe(value);
                                    });
                                  },
                                ),
                                TextButton(
                                  onPressed: () {
                                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                        'loginSn_remeberMe_btn_click',
                                        'LoginScreen',
                                        'Remember Me Button Click');
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //       builder: (context) => RegisterScreen()),
                                    // ),
                                  },
                                  child: const Text(
                                    'Remember Me',
                                    style: TextStyle(
                                        fontFamily: 'segoe',
                                        fontSize: 10,
                                        // fontWeight: FontWeight.w600,
                                        color: Color(0xFF7D7979)),
                                  ),
                                ),
                              ],
                            ),
                            const Expanded(
                              child: Text(''),
                            ),
                            TextButton(
                              onPressed: () {
                                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                    'loginSn_forgotPWD_btn_click',
                                    'LoginScreen',
                                    'Forgot Password Button Click');
                                FirebaseAnalyticsGA4().setCurrentScreen(
                                    "ForgotPasswordScreen", "LoginScreen");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgotPassword()),
                                ).then((value) {
                                  emailController.text = '';
                                  passwordController.text = '';
                                });
                              },
                              child: const Text(
                                'Forgot Password ?',
                                style: TextStyle(
                                    fontFamily: 'segoe',
                                    fontSize: 10,
                                    //fontWeight: FontWeight.w600,
                                    color: Color(0xFF723DA7)),
                              ),
                            ),
                          ],
                        ),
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
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 100),
                                shape: RoundedRectangleBorder(
                                    side:
                                        BorderSide(color: AppColors.btnPinkColor),
                                    borderRadius: BorderRadius.circular(5.0))),
                            onPressed: () {
                              // print("successful");
                              // if (_formKey.currentState!.validate()) {
                              //   FirebaseAnalyticsGA4().sendAnalyticsEvent(
                              //       'loginSn_login_btn_click',
                              //       'LoginScreen',
                              //       'Login Button Click');
                              //   loginApi();
                              // }
                              if (_formKey.currentState!.validate() &&
                                  EmailValidator.validate(emailController.text) &&
                                  emailController.text.isNotEmpty) {
                                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                    'loginSn_login_btn_click',
                                    'LoginScreen',
                                    'Login Button Click');
                                loginApi();
                              } else if (emailController.text.isEmpty) {
                                Fluttertoast.showToast(
                                  msg: 'Please enter your email',
                                  gravity: ToastGravity.CENTER,
                                  toastLength: Toast.LENGTH_SHORT,
                                );
                              } else if (emailController.text.isNotEmpty &&
                                  !EmailValidator.validate(
                                      emailController.text)) {
                                Fluttertoast.showToast(
                                  msg: 'Please enter your vaild email',
                                  gravity: ToastGravity.CENTER,
                                  toastLength: Toast.LENGTH_SHORT,
                                );
                              }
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
                                      'loginSn_signup_btn_click',
                                      'LoginScreen',
                                      'Sign Up Button Click');
                                  FirebaseAnalyticsGA4().setCurrentScreen(
                                      "SignUpScreen", "LoginScreen");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          const SignUp(),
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
    );
  }

  Future loginApi() async {
    showLoader(context);
    var url = Uri.parse(login); // final List<EventList> data;
    try {
      var response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode({
            "email": emailController.text,
            "password": passwordController.text,
            "device_id": _deviceId,
          }));
          print("-----------------------------");
      print(response.statusCode);
//      isLoading = false;

      if (200 == response.statusCode) {
          Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
       
      
        LoginCallBackModelOTP model =
            LoginCallBackModelOTP.fromJson(jsonResponse);
        // Navigator.pop(context);
        // showToast(model.message);
        showToast("Successfully login!");

        UserPreferences.setUserModelData(model);
        UserPreferences.setDeviceId(_deviceId);
        Map<String, dynamic> map =
            json.decode(UserPreferences.getUserModelData()!);
        print('Map = $map');
        UserPreferences.setUserLogin(true);
        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setBool("Logged_IN", true);
        FirebaseAnalyticsGA4()
            .setCurrentScreen("DashboardScreen", "LoginScreen");
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) => const Dashboard()));
        
      } else if (500 == response.statusCode) {
        Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
        showToast("Mobile Number Not Verified or OTP not correct");
        // showToast(jsonResponse.message);
        
        } else if (401 == response.statusCode) {
        Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
        // showToast(jsonResponse.message);
        
            showToast(jsonResponse["message"]);
        
      } else {
        //  isLoading = false;
        Navigator.pop(context);
        return showToast("Please enter valid email id or password");
      }
    } catch (e) {
      // isLoading = false;
      print(e);
    }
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
}
