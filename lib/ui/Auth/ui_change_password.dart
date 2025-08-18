import 'dart:convert';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../util/app_util.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({Key? key}) : super(key: key);

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isObscurePassword = false;
  bool _isObscurePassword1 = false;
  bool _isObscurePassword2 = false;

  late LoginCallBackModelOTP _userModel;
  late String _deviceId = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UserPreferences.init();
    Map<String, dynamic> map = json.decode(UserPreferences.getUserModelData()!);
    print('Map = $map');
    _userModel = LoginCallBackModelOTP.fromJson(map);
    _deviceId = UserPreferences.getDeviceId()!;
  }

  // void _toggle() {
  //   setState(() {
  //     _isObscurePassword = !_isObscurePassword;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(
                height: 30,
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
              Form(
                key: _formKey,
                child: SingleChildScrollView(
                  // physics: AlwaysScrollableScrollPhysics(),
                  physics: const NeverScrollableScrollPhysics(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 0,
                      ),
                      const Padding(
                        padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                        child: Text(
                          'Change Password',
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontSize: 22,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                        child: Image.asset(
                          AppAssetsConstants.OTPImg,
                          height: 140,
                          width: 200,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: oldPassword,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter old password';
                                }
                                return null;
                              },
                              obscureText: _isObscurePassword,
                              decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: Icon(_isObscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility),
                                    padding: const EdgeInsets.only(bottom: 2.0),
                                    onPressed: () {
                                      setState(() {
                                        _isObscurePassword = !_isObscurePassword;
                                      });
                                    },
                                  ),
                                  prefixIcon: Image.asset(
                                    AppAssetsConstants.lock_icon,
                                    height: 10,
                                    width: 10,
                                  ),
                                  border: const UnderlineInputBorder(),
                                  labelText: 'Old Password'),
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: AppColors.editText),
                              keyboardType: TextInputType.visiblePassword,
                            ),
                            TextFormField(
                              controller: newPassword,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter new password';
                                }
                                return null;
                              },
                              obscureText: _isObscurePassword1,
                              decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: Icon(_isObscurePassword1
                                        ? Icons.visibility_off
                                        : Icons.visibility),
                                    padding: const EdgeInsets.only(bottom: 2.0),
                                    onPressed: () {
                                      setState(() {
                                        _isObscurePassword1 =
                                            !_isObscurePassword1;
                                      });
                                    },
                                  ),
                                  prefixIcon:
                                      Image.asset(AppAssetsConstants.lock_icon),
                                  border: const UnderlineInputBorder(),
                                  labelText: 'New Password'),
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: AppColors.editText),
                              keyboardType: TextInputType.visiblePassword,
                            ),
                            TextFormField(
                              controller: confirmPassword,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please confirm new password';
                                } else if (newPassword.text !=
                                    confirmPassword.text) {
                                  return 'Both Password should be same';
                                }
                                return null;
                              },
                              obscureText: _isObscurePassword2,
                              decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: Icon(_isObscurePassword2
                                        ? Icons.visibility_off
                                        : Icons.visibility),
                                    padding: const EdgeInsets.only(bottom: 2.0),
                                    onPressed: () {
                                      setState(() {
                                        _isObscurePassword2 =
                                            !_isObscurePassword2;
                                      });
                                    },
                                  ),
                                  prefixIcon:
                                      Image.asset(AppAssetsConstants.lock_icon),
                                  border: const UnderlineInputBorder(),
                                  labelText: 'Confirm Password'),
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: AppColors.editText),
                              keyboardType: TextInputType.visiblePassword,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 25.5, 26, 88),
                        child: SizedBox(
                          width: 323,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                    'changePWDSn_resetpwd_btn_click',
                                    'ChangePasswordScreen',
                                    'ChangePasswordScreen Reset Password Button Click');
                                changePasswordAPI();
                                print("successful");
                                return;
                              } else {
                                print("UnSuccessfull");
                              }
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.btnPinkColor),
                            child: const Text(
                              'RESET PASSWORD',
                              style: TextStyle(
                                  letterSpacing: 1.1,
                                  fontFamily: 'arial',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                  color: Color(0xFFFFFFFF)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 50,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future changePasswordAPI() async {
    print(_userModel.data.userSessionToken);
    showLoader(context);
    print("G1---->");

    var url = Uri.parse(change_password); // final List<EventList> data;
    try {
      var response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode({
            "session_token": _userModel.data.userSessionToken,
            "old_password": oldPassword.text,
            "new_password": newPassword.text,
            "conf_password": confirmPassword.text,
            "device_id": _deviceId,
          }));
      print(
          "G1---->   session_token: ${_userModel.data.userSessionToken}, old_password: ${oldPassword.text}, new_password: ${newPassword.text},conf_password: ${confirmPassword.text},device_id: $_deviceId,");
      print("G1---->${response.statusCode.toString()}");

      print(response.body.toString());
      if (200 == response.statusCode) {
        final jsonResponse = json.decode(response.body.toString());
        // LoginCallBackModelOTP model =
        //     LoginCallBackModelOTP.fromJson(jsonResponse);
        print("G1---->${jsonResponse.toString()}");

        showToast("Password updated successfully.");
        Navigator.pop(context);
        // showToast(model.message);
        // UserPreferences.setUserModelData(model);
        // Map<String, dynamic> map =
        //     json.decode(UserPreferences.getUserModelData()!);
        // print('Map = $map');
        UserPreferences.setUserLogin(true);
        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setBool("Logged_IN", true);
        FirebaseAnalyticsGA4().setCurrentScreen("Dashboard", "ChangePassword");
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (BuildContext context) => const Dashboard()));
      } else if (500 == response.statusCode) {
        Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
        showToast("Something went wrong");
      } else {
        //  isLoading = false;
        print('Map = $response');
        Navigator.pop(context);
        return showToast("Oops!,Please try again later");
        // return showToast("${response.message}");
      }
    } catch (e) {
      // isLoading = false;
      print(e);
    }
  }
}
