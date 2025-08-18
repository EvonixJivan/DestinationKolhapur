import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_city_list.dart';
import 'package:kolhapur_tourism/model/model_stateList.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import '../../model/model_register.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  DateTime currentDate = DateTime.now();
  var selected_date = "select";
  final NetworkUtil _networkUtil = NetworkUtil();
  var dropdownValuecity;
  var dropdownValuestate;
  var dropdownAge;
  List<StateList> _stateList = List.empty(growable: true);
  List<CityList> _cityList = List.empty(growable: true);
  String selectedAge = "Age";
  String selectedCity = "City";
  late String _deviceId = "";

  final _formKey = GlobalKey<FormState>();
  var txt_password = TextEditingController();
  var txt_comfirmPass = TextEditingController();
  var txt_mobile = TextEditingController();
  var txt_email = TextEditingController();
  var txt_userName = TextEditingController();
  var txt_city = TextEditingController();
  var txt_age = TextEditingController();
  var txt_dob = TextEditingController();
  bool value = true;

  @override
  void initState() {
    UserPreferences.init();
    if (UserPreferences.getDeviceId() != null) {
      _deviceId = UserPreferences.getDeviceId()!;
    } else {
      _deviceId = '';
    }
    getStateListAPIClicked();
    super.initState();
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
                Padding(
                  padding: const EdgeInsets.only(right: 30, left: 30),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sign Up',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: AppColors.TextBlue,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 22),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Please fill the bellow details and create you account',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: AppColors.textLightGrey,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w500,
                              fontSize: 12),
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        Row(
                          children: [
                            Text(
                              'User Name ',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '*',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.btnPinkColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        TextFormField(
                          textAlign: TextAlign.start,
                          controller: txt_userName,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter user name';
                            }
                            return null;
                          },
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSignUpGrey),
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                              color: AppColors.textLightGrey,
                            ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                          ),
                          keyboardType: TextInputType.name,
                          textCapitalization: TextCapitalization.words,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(
                                RegExp("[a-zA-Z-0-9 ]")),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              'Email address  ',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '*',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.btnPinkColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        TextFormField(
                          textAlign: TextAlign.start,
                          controller: txt_email,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter email';
                            }
                            return null;
                          },
                          style: const TextStyle(
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                              color: AppColors.textLightGrey,
                            ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              'Mobile Number ',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '*',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.btnPinkColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        TextFormField(
                            textAlign: TextAlign.start,
                            controller: txt_mobile,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter mobile number';
                              } else if (value.length < 10 || value.length > 15) {
                                return 'Please enter valid mobile no';
                              }
                              return null;
                            },
                            maxLength: 10,
                            textInputAction: TextInputAction.next,
                            style: TextStyle(
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSignUpGrey),
                            decoration: InputDecoration(
                              labelStyle: TextStyle(
                                color: AppColors.textSignUpGrey,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColors.textLightGrey),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColors.textLightGrey),
                              ),
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                                signed: true, decimal: true),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10)
                            ]),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Row(
                            children: [
                              Text(
                                "Age",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: Container(
                            margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier * 2,
                            ),
                            height: 55,
                            child: FormField<String>(
                              builder: (FormFieldState<String> state) {
                                return InputDecorator(
                                        decoration: InputDecoration(
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors
                                                  .textSignUpGrey, 
                                              width:
                                                  0.5, 
                                            ),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors
                                                  .textSignUpGrey,
                                              width: 0.5,
                                            ),
                                          ),
                                          border: const UnderlineInputBorder(),
                                          hintStyle: const TextStyle(
                                              color: Colors.black),
                                        ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      hint: Text(selectedAge,
                                          style: const TextStyle(
                                              color: Colors.grey, fontSize: 14)),
                                      dropdownColor: AppColors.btnTextColor,
                                      iconEnabledColor: AppColors.btnPinkColor,
                                      value: dropdownAge,
                                      isDense: true,
                                      onChanged: (newValue) {
                                        setState(() {
                                          selectedAge = newValue!;
                                          dropdownAge = newValue;
                                          print(dropdownAge + "age");
                                        });
                                      },
                                      items: <String>[
                                        '14',
                                        '15',
                                        '16',
                                        '17',
                                        '18',
                                        '19',
                                        '20',
                                        '21',
                                        '22',
                                        '23',
                                        '24',
                                        '25',
                                        '26',
                                        '27',
                                        '29',
                                        '30',
                                        '31',
                                        '32',
                                        '33',
                                        '34',
                                        '35',
                                        '36',
                                        '37',
                                        '38',
                                        '39',
                                        '40',
                                        '41',
                                        '42',
                                        '43',
                                        '44',
                                        '45',
                                        '46',
                                        '47',
                                        '48',
                                        '49',
                                        '50',
                                        '51',
                                        '52',
                                        '53',
                                        '54',
                                        '55',
                                        '56',
                                        '57',
                                        '58',
                                        '59',
                                        '60',
                                        '61',
                                        '62',
                                        '63',
                                        '64',
                                        '65',
                                        '66',
                                        '67',
                                        '68',
                                        '69',
                                        '70',
                                        '71',
                                        '72',
                                        '73',
                                        '74',
                                        '75',
                                      ].map<DropdownMenuItem<String>>(
                                          (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              'State',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                color: AppColors.textColor,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: Container(
                            margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier * 2,
                            ),
                            height: 55,
                            child: FormField<String>(
                              builder: (FormFieldState<String> state) {
                                return InputDecorator(
                                        decoration: InputDecoration(
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors
                                                  .textSignUpGrey, 
                                              width:
                                                  0.5, 
                                            ),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors
                                                  .textSignUpGrey,
                                              width: 0.5,
                                            ),
                                          ),
                                          border: const UnderlineInputBorder(),
                                          hintStyle: const TextStyle(
                                              color: Colors.black),
                                        ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      hint: const Text("State",
                                          style: TextStyle(
                                              color: Colors.grey, fontSize: 14)),
                                      dropdownColor: AppColors.btnTextColor,
                                      iconEnabledColor: AppColors.btnPinkColor,
                                      value: dropdownValuestate,
                                      isDense: true,
                                      onChanged: (newValue) {
                                        setState(() {
                                          dropdownValuestate = newValue;
                                          getCityListAPIClicked();
                                        });
                                      },
                                      items: _stateList.map((model) {
                                        return DropdownMenuItem(
                                          value: model.id.toString(),
                                          child: Text(
                                            model.name.toString(),
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              'City ',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: Container(
                            margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier * 2,
                            ),
                            height: 55,
                            child: FormField<String>(
                              builder: (FormFieldState<String> state) {
                                return InputDecorator(
                                        decoration: InputDecoration(
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors
                                                  .textSignUpGrey, 
                                              width:
                                                  0.5, 
                                            ),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                              color: AppColors
                                                  .textSignUpGrey,
                                              width: 0.5,
                                            ),
                                          ),
                                          border: const UnderlineInputBorder(),
                                          hintStyle: const TextStyle(
                                              color: Colors.black),
                                        ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      hint: Text(selectedCity,
                                          style: const TextStyle(
                                              color: Colors.grey, fontSize: 14)),
                                      dropdownColor: AppColors.btnTextColor,
                                      iconEnabledColor: AppColors.btnPinkColor,
                                      value: dropdownValuecity,
                                      isDense: true,
                                      onChanged: (newValue) {
                                        setState(() {
                                          print('${newValue!}newValue');
                                          selectedCity = newValue;
                                          dropdownValuecity = newValue;
                                        });
                                      },
                                      items: _cityList.map((model) {
                                        return DropdownMenuItem(
                                          value: model.name.toString(),
                                          child: Text(
                                            model.name.toString(),
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              'Password ',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '*',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.btnPinkColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        TextFormField(
                          textAlign: TextAlign.start,
                          controller: txt_password,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter password';
                            }
                            return null;
                          },
                          style: const TextStyle(
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                              color: AppColors.textLightGrey,
                            ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                          ),
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: true,
                          textInputAction: TextInputAction.next,
                          enableSuggestions: false,
                          autocorrect: false,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              'Confirm Password ',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              '*',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                  color: AppColors.btnPinkColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        TextFormField(
                          textAlign: TextAlign.start,
                          controller: txt_comfirmPass,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter confirm password';
                            } else if (txt_password.text !=
                                txt_comfirmPass.text) {
                              return 'Both Password should be same';
                            }
                            return null;
                          },
                          style: const TextStyle(
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                              color: AppColors.textLightGrey,
                            ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.textLightGrey),
                            ),
                          ),
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: true,
                          textInputAction: TextInputAction.next,
                          enableSuggestions: false,
                          autocorrect: false,
                        ),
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
                              checkColor: AppColors.check_purpul,
                              value: value,
                              // onChanged: (bool? value) {},
                              onChanged: (bool? value) {
                                setState(() {
                                  this.value = value!;
                                });
                              }
                            ),
                            RichText(
                              text: TextSpan(
                                // Note: Styles for TextSpans must be explicitly defined.
                                // Child text spans will inherit styles from parent
                                style: TextStyle(
                                  color: AppColors.greyTextColor,
                                  fontSize: 10,
                                  fontFamily: 'segoe-ui',
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                      text: 'I Agree all the ',
                                      style: TextStyle(
                                        color: AppColors.textLightGrey,
                                        fontFamily: 'segoe-ui',
                                        fontWeight: FontWeight.w600,
                                      )),
                                  TextSpan(
                                      text: 'Terms & Conditions ',
                                      style: TextStyle(
                                        color: AppColors.txtTermsCondition,
                                        fontFamily: 'segoe-ui',
                                        fontWeight: FontWeight.w400,
                                      )),
                                  TextSpan(
                                      text: 'and ',
                                      style: TextStyle(
                                        color: AppColors.textLightGrey,
                                        fontFamily: 'segoe-ui',
                                        fontWeight: FontWeight.w600,
                                      )),
                                  TextSpan(
                                      text: 'Privacy Policy',
                                      style: TextStyle(
                                        color: AppColors.txtTermsCondition,
                                        fontFamily: 'segoe-ui',
                                        fontWeight: FontWeight.w600,
                                      )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ]),
                ),
                const SizedBox(
                  height: 10,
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
                        padding: const EdgeInsets.symmetric(horizontal: 120),
                        shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColors.btnPinkColor),
                            borderRadius: BorderRadius.circular(5.0))),
                    onPressed: () {
                      if (_formKey.currentState!.validate() &&
                          EmailValidator.validate(txt_email.text) &&
                          txt_email.text.isNotEmpty &&
                          txt_mobile.text.isNotEmpty &&
                          txt_mobile.text.trim().length == 10) {
                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                            'signupSn_signup_btn_click',
                            'SignUpScreen',
                            'Sign up Button Click');
                        btnSignUpClicked();
                      } else if (txt_email.text.isEmpty) {
                        Fluttertoast.showToast(
                          msg: 'Please enter your email',
                          gravity: ToastGravity.CENTER,
                          toastLength: Toast.LENGTH_SHORT,
                        );
                      } else if (txt_email.text.isNotEmpty &&
                          !EmailValidator.validate(txt_email.text)) {
                        Fluttertoast.showToast(
                          msg: 'Please enter your vaild email',
                          gravity: ToastGravity.CENTER,
                          toastLength: Toast.LENGTH_SHORT,
                        );
                      } else if (txt_mobile.text.isEmpty) {
                        Fluttertoast.showToast(
                          msg: 'Please enter mobile number',
                          gravity: ToastGravity.CENTER,
                          toastLength: Toast.LENGTH_SHORT,
                        );
                      } else if (txt_mobile.text.trim().length != 10) {
                        Fluttertoast.showToast(
                          msg: 'Please enter your 10 digit mobile number',
                          gravity: ToastGravity.CENTER,
                          toastLength: Toast.LENGTH_SHORT,
                        );
                      }
      
                      // if (_formKey.currentState!.validate()) {
                      //   FirebaseAnalyticsGA4().sendAnalyticsEvent(
                      //       'signupSn_signup_btn_click',
                      //       'SignUpScreen',
                      //       'Sign up Button Click');
                      //   btnSignUpClicked();
                      //   print("successful");
                      //   // return;
                      //   // }
                      // } else {
                      //   print("UnSuccessfull");
                      //   return;
                      // }
                    },
                    child: Text(
                      'SIGN UP',
                      style: TextStyle(
                          fontFamily: 'segoe-ui',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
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
                        "Already have an account?",
                        style: TextStyle(
                            color: AppColors.greyAccountTextColor,
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w600,
                            fontSize: 14),
                      ),
                      TextButton(
                        onPressed: () {
                          FirebaseAnalyticsGA4().sendAnalyticsEvent(
                              'signupSn_signin_btn_click',
                              'SignUpScreen',
                              'Sign in Button Click');
                          FirebaseAnalyticsGA4()
                              .setCurrentScreen("LoginScreen", "SignScreen");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) => const LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign In",
                          style: TextStyle(
                              color: AppColors.btnPinkColor,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w800,
                              fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future btnSignUpClicked() async {
    await UserPreferences.init();

    var map = <String, dynamic>{};

    map["name"] = txt_userName.text;
    map["email"] = txt_email.text;
    map["phone"] = txt_mobile.text;
    map["password"] = txt_password.text;
    map["conf_password"] = txt_comfirmPass.text;
    map["city"] = selectedCity.toString();
    map["dob"] = "0000-00-00";
    map["age"] = selectedAge.toString();
    map["device_id"] = _deviceId;

    print("map Listt ---------> ($map)");
    try {
      showLoader(context);
      _networkUtil.post(Uri.parse(register), body: map).then((dynamic res) {
        //Navigator.pop(context);
        print("register API called");
        try {
          AppLog.showLog(res.toString());
          RegisterCallBack registerApiCallBack = RegisterCallBack.fromJson(res);
          if (registerApiCallBack.success == true) {
            print("register API called  ---> 2 ");
            Navigator.pop(context);
            Alert(
              context: context, type: AlertType.success,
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
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("LoginScreen", "SignScreen");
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

  Future getStateListAPIClicked() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        // var map = new Map<String, dynamic>();
        // map["language_id"] = "1" ;

        print(' API Url:----> $states');
        showLoader(context);
        _networkUtil.get(Uri.parse(states)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            ModelListCallBack stateListApiCallBack =
                ModelListCallBack.fromJson(res);
            if (stateListApiCallBack.result != null) {
              if (stateListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _stateList = stateListApiCallBack.data;
                });
              } else {
                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      //Navigator.pop(context);
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  Future getCityListAPIClicked() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        var map = <String, dynamic>{};
        map["state_id"] = dropdownValuestate;

        print(' API Url:----> $city');
        showLoader(context);
        _networkUtil.post(Uri.parse(city), body: map).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            CityListCallBack cityListApiCallBack =
                CityListCallBack.fromJson(res);
            if (cityListApiCallBack.result != null) {
              if (cityListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _cityList = cityListApiCallBack.data;
                });
              } else {
                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      //Navigator.pop(context);
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }
}
