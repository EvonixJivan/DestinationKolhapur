import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:kolhapur_tourism/model/model_city_list.dart';
import 'package:kolhapur_tourism/model/model_stateList.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_change_password.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_splash_screen.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../util/network_util.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  _EditProfileState createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  DateTime currentDate = DateTime.now();
  var selected_date = "select";
  late String _deviceId = "";

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();
  var dropdownValuecity;
  var dropdownValuestate;
  final NetworkUtil _networkUtil = NetworkUtil();

  List<StateList> _stateList = List.empty(growable: true);
  List<CityList> _cityList = List.empty(growable: true);
  var txt_userName = TextEditingController();
  var txt_email = TextEditingController();
  var txt_mobile = TextEditingController();
  var txt_address = TextEditingController();
  var txt_city = TextEditingController();
  var txt_state = TextEditingController();
  var txt_dob = TextEditingController();
  late LoginCallBackModelOTP _userModel;
  var selectedImage;
  var imagePicker;

  @override
  void initState() {
    // TODO: implement initState
    getStateListAPIClicked();
    super.initState();

    UserPreferences.init();
    Map<String, dynamic> map = json.decode(UserPreferences.getUserModelData()!);
    print('Map = $map');
    _userModel = LoginCallBackModelOTP.fromJson(map);
    imagePicker = ImagePicker();

    txt_userName.text = _userModel.data.name;
    txt_email.text = _userModel.data.email;
    txt_mobile.text = _userModel.data.phone;
    txt_address.text = _userModel.data.address;
    txt_dob.text = _userModel.data.dob;
    if (_userModel.data.state != '' ||
        _userModel.data.state != null ||
        _userModel.data.state.isNotEmpty) {
      txt_state.text = _userModel.data.state;
    } else {
      txt_state.text = _userModel.data.state;
    }
    if (_userModel.data.city != '' ||
        _userModel.data.city != null ||
        _userModel.data.city.isNotEmpty) {
      txt_city.text = _userModel.data.city;
    } else {
      txt_city.text = _userModel.data.city;
    }
    UserPreferences.init();
    _deviceId = UserPreferences.getDeviceId() ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        key: scaffoldKey,
        extendBodyBehindAppBar: true,
        body: SingleChildScrollView(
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
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 16,
                      top: SizeConfig.heightMultiplier * 0,
                      right: 16,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                      },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              'Profile Setting',
                              style: TextStyle(
                                color: AppColors.profileSettingText,
                                fontSize: 22,
                                fontFamily: 'OpenSans',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Center(
                              child: Stack(
                                children: [
                                  Container(
                                      width: 150,
                                      height: 150,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1,
                                            color: AppColors.btnPinkColor),
                                        boxShadow: [
                                          BoxShadow(
                                              spreadRadius: 2,
                                              blurRadius: 10,
                                              color:
                                                  Colors.black.withOpacity(0.1),
                                              offset: const Offset(0, 10))
                                        ],
                                        shape: BoxShape.circle,
                                      ),
                                      child: selectedImage != null
                                          ? CircleAvatar(
                                              radius: 75,
                                              backgroundImage: FileImage(
                                                  File(selectedImage.path)),
                                            )
                                          : _userModel.data.profile_pic !=
                                                      null ||
                                                  _userModel.data.profile_pic
                                                      .isNotEmpty
                                              ? CachedNetworkImage(
                                                  imageUrl: _userModel
                                                      .data.profile_pic,
                                                  imageBuilder: (context,
                                                          imageProvider) =>
                                                      Stack(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: 75,
                                                        backgroundImage:
                                                            imageProvider,
                                                      )
                                                    ],
                                                  ),
                                                  placeholder: (context, url) =>
                                                      const CircleAvatar(
                                                          backgroundColor:
                                                              Colors.white,
                                                          radius: 75,
                                                          child: Center(
                                                              child:
                                                                  CircularProgressIndicator())),
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      CircleAvatar(
                                                          backgroundColor:
                                                              Colors.white,
                                                          radius: 75,
                                                          child: Image.asset(
                                                              AppAssetsConstants
                                                                  .profileImg)),
                                                )
                                              : Image.asset(AppAssetsConstants
                                                  .profileImg)),
                                  Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            width: 1,
                                            color: Colors.transparent,
                                          ),
                                          color: Colors.white,
                                        ),
                                        child: IconButton(
                                          icon: Icon(
                                            Icons.camera_alt,
                                            color: AppColors.btnPinkColor,
                                            size: 30,
                                          ),
                                          onPressed: () {
                                            _showCupertinoModalSheet();
                                            setState(() {});
                                            //   showModalBottomSheet<void>(
                                            //       backgroundColor:
                                            //           Colors.transparent,
                                            //       context: context,
                                            //       builder:
                                            //           (BuildContext context) {
                                            //         //   return StatefulBuilder(builder:
                                            //         //       (BuildContext context,
                                            //         //           StateSetter setState) {
                                            //         return Container(
                                            //           height: 180,
                                            //           decoration: const BoxDecoration(
                                            //             color: Colors.white,
                                            //             borderRadius:
                                            //                  BorderRadius.only(
                                            //               topLeft: Radius
                                            //                   .circular(30.0),
                                            //               topRight: Radius
                                            //                   .circular(30.0),
                                            //             ),
                                            //           ),
                                            //           margin: const EdgeInsets.fromLTRB(
                                            //               0, 0, 0, 0),
                                            //           // color: Colors.white,
                                            //           child: Column(
                                            //             crossAxisAlignment:
                                            //                 CrossAxisAlignment
                                            //                     .center,
                                            //             //mainAxisSize: MainAxisSize.min,
                                            //             children: <Widget>[
                                            //               Row(
                                            //                 children: [
                                            //                 const  Expanded(
                                            //                     child: Text(''),
                                            //                   ),
                                            //                   IconButton(
                                            //                       icon: Icon(
                                            //                           Icons
                                            //                               .cancel,
                                            //                           color: AppColors
                                            //                               .btnPinkColor),
                                            //                       onPressed: () =>
                                            //                           Navigator.pop(
                                            //                               context)),
                                            //                 ],
                                            //               ),
                                            //              const SizedBox(
                                            //                 height: 20,
                                            //               ),
                                            //               Row(
                                            //                 children: [
                                            //                  const SizedBox(
                                            //                     width: 15,
                                            //                   ),
                                            //                   Container(
                                            //                       height: 70,
                                            //                       width: 70,
                                            //                       decoration:
                                            //                           BoxDecoration(
                                            //                               shape: BoxShape
                                            //                                   .circle,
                                            //                               border: Border
                                            //                                   .all(
                                            //                                 width:
                                            //                                     1,
                                            //                                 color:
                                            //                                     Theme.of(context).scaffoldBackgroundColor,
                                            //                               ),
                                            //                               color: AppColors
                                            //                                   .btnPinkColor),
                                            //                       child:
                                            //                           IconButton(
                                            //                               icon:
                                            //                                   const Icon(
                                            //                                 FontAwesomeIcons
                                            //                                     .camera,
                                            //                                 color:
                                            //                                     Colors.white,
                                            //                                 size:
                                            //                                     30,
                                            //                               ),
                                            //                               onPressed:
                                            //                                   () async {
                                            //                                 // try {
                                            //                                 //   //_imageFile =
                                            //                                 //   XFile? file = await ImagePicker().pickImage(
                                            //                                 //       source: ImageSource
                                            //                                 //           .camera,
                                            //                                 //       maxHeight:
                                            //                                 //       200,
                                            //                                 //       maxWidth:
                                            //                                 //       200,
                                            //                                 //       imageQuality:
                                            //                                 //       70);
                                            //                                 //   setState(
                                            //                                 //           () {
                                            //                                 //         _imageFile =
                                            //                                 //             File(file!.path);
                                            //                                 //       });
                                            //                                 // } catch (e) {
                                            //                                 //   _pickImageError =
                                            //                                 //       e;
                                            //                                 //   //showBottomToast("Image picker error: $_pickImageError");
                                            //                                 // }
                                            //                               })),
                                            //                   SizedBox(
                                            //                     width: 15,
                                            //                   ),
                                            //                   Container(
                                            //                       height: 70,
                                            //                       width: 70,
                                            //                       decoration:
                                            //                           BoxDecoration(
                                            //                               shape: BoxShape
                                            //                                   .circle,
                                            //                               border: Border
                                            //                                   .all(
                                            //                                 width:
                                            //                                     1,
                                            //                                 color:
                                            //                                     Theme.of(context).scaffoldBackgroundColor,
                                            //                               ),
                                            //                               color: AppColors
                                            //                                   .btnPinkColor),
                                            //                       child:
                                            //                           IconButton(
                                            //                               icon:
                                            //                                   Icon(
                                            //                                 FontAwesomeIcons
                                            //                                     .image,
                                            //                                 color:
                                            //                                     Colors.white,
                                            //                                 size:
                                            //                                     30,
                                            //                               ),
                                            //                               onPressed:
                                            //                                   () async {
                                            //                                 // try {
                                            //                                 //   XFile? file = await ImagePicker().pickImage(
                                            //                                 //       source: ImageSource
                                            //                                 //           .gallery,
                                            //                                 //       maxHeight:
                                            //                                 //       200,
                                            //                                 //       maxWidth:
                                            //                                 //       200,
                                            //                                 //       imageQuality:
                                            //                                 //       70);
                                            //                                 //   setState(
                                            //                                 //           () {
                                            //                                 //         _imageFile =
                                            //                                 //             File(file!.path);
                                            //                                 //       });
                                            //                                 // } catch (e) {
                                            //                                 //   _pickImageError =
                                            //                                 //       e;
                                            //                                 //   //showBottomToast("Image picker error: $_pickImageError");
                                            //                                 // }
                                            //                               })),
                                            //                 ],
                                            //               )
                                            //             ],
                                            //           ),
                                            //         );
                                            //       });
                                            // });
                                          },
                                        ),
                                      )),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Text(
                                  'User Name ',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '*',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: AppColors.btnPinkColor,
                                      fontFamily: 'segoe-ui',
                                      fontWeight: FontWeight.w600),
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
                                  // fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                  color: AppColors.textSignUpGrey),
                              decoration: InputDecoration(
                                labelStyle: TextStyle(
                                  color: AppColors.textLightGrey,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textLightGrey),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textLightGrey),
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
                                  'Email address ',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '*',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: AppColors.btnPinkColor,
                                      fontFamily: 'segoe-ui',
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            TextFormField(
                              textAlign: TextAlign.start,
                              controller: txt_email,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter email address';
                                }
                                return null;
                              },
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  // fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                  color: AppColors.textSignUpGrey),
                              decoration: InputDecoration(
                                labelStyle: TextStyle(
                                  color: AppColors.textLightGrey,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textLightGrey),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textLightGrey),
                                ),
                              ),
                              keyboardType: TextInputType.text,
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
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '*',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: AppColors.btnPinkColor,
                                      fontFamily: 'segoe-ui',
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            TextFormField(
                                textAlign: TextAlign.start,
                                controller: txt_mobile,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter mobile number';
                                  }
                                  return null;
                                },
                                style: TextStyle(
                                    fontFamily: 'segoe-ui',
                                    // fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                    color: AppColors.textSignUpGrey),
                                decoration: InputDecoration(
                                  labelStyle: TextStyle(
                                    color: AppColors.textLightGrey,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.textLightGrey),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.textLightGrey),
                                  ),
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        signed: true, decimal: true),
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10)
                                ]),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Addresss',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '*',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: AppColors.btnPinkColor,
                                      fontFamily: 'segoe-ui',
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            TextFormField(
                              textAlign: TextAlign.start,
                              controller: txt_address,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter address';
                                }
                                return null;
                              },
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  // fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                  color: AppColors.textSignUpGrey),
                              decoration: InputDecoration(
                                labelStyle: TextStyle(
                                  color: AppColors.textLightGrey,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textLightGrey),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      color: AppColors.textLightGrey),
                                ),
                              ),
                              keyboardType: TextInputType.text,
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
                                // Text(
                                //   '*',
                                //   textAlign: TextAlign.start,
                                //   style: TextStyle(
                                //       color: AppColors.btnPinkColor,
                                //       fontFamily: 'segoe-ui',
                                //       fontWeight: FontWeight.w600),
                                // ),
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
                                            color: AppColors.textSignUpGrey,
                                            width: 0.5,
                                          ),
                                        ),
                                        focusedBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                            color: AppColors.textSignUpGrey,
                                            width: 0.5,
                                          ),
                                        ),
                                        border: const UnderlineInputBorder(),
                                        hintStyle: const TextStyle(
                                            color: Colors.black),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          hint: Text(
                                              txt_state.text == ''
                                                  ? "State"
                                                  : txt_state.text,
                                              style: TextStyle(
                                                  color: txt_state.text == ''
                                                      ? Colors.grey
                                                      : Colors.black,
                                                  fontSize: 14)),
                                          dropdownColor: Colors.white,
                                          iconEnabledColor:
                                              AppColors.btnPinkColor,
                                          value: dropdownValuestate,
                                          isDense: true,
                                          onChanged: (newValue) {
                                            setState(() {
                                              dropdownValuestate = newValue;
                                              // txt_state.text = dropdownValuestate;
                                              if (_stateList.isNotEmpty) {
                                                for (var model in _stateList) {
                                                  if (model.id.toString() ==
                                                      newValue) {
                                                    print(
                                                        'g1---->${model.name}');
                                                    txt_state.text = model.name;
                                                    break;
                                                  }
                                                }
                                              }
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
                                  'City',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                // Text(
                                //   '*',
                                //   textAlign: TextAlign.start,
                                //   style: TextStyle(
                                //       color: AppColors.btnPinkColor,
                                //       fontFamily: 'segoe-ui',
                                //       fontWeight: FontWeight.w600),
                                // ),
                              ],
                            ),
                            _cityList.isNotEmpty
                                ? Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                    child: Container(
                                        margin: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier * 2,
                                        ),
                                        height: 55,
                                        child: FormField<String>(
                                          builder:
                                              (FormFieldState<String> state) {
                                            return InputDecorator(
                                              decoration: InputDecoration(
                                                enabledBorder:
                                                    UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: AppColors
                                                        .textSignUpGrey,
                                                    width: 0.5,
                                                  ),
                                                ),
                                                focusedBorder:
                                                    UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: AppColors
                                                        .textSignUpGrey,
                                                    width: 0.5,
                                                  ),
                                                ),
                                                border:
                                                    const UnderlineInputBorder(),
                                                hintStyle: const TextStyle(
                                                    color: Colors.black),
                                              ),
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: DropdownButton<String>(
                                                  hint: Text(
                                                    txt_city.text == ''
                                                        ? "City"
                                                        : txt_city.text,
                                                    style: TextStyle(
                                                      color:
                                                          txt_state.text == ''
                                                              ? Colors.grey
                                                              : Colors.black,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                  dropdownColor: Colors.white,
                                                  iconEnabledColor:
                                                      AppColors.btnPinkColor,
                                                  value: dropdownValuecity,
                                                  isDense: true,
                                                  onChanged: (newValue) {
                                                    setState(() {
                                                      dropdownValuecity =
                                                          newValue;
                                                      if (_cityList
                                                          .isNotEmpty) {
                                                        for (var model
                                                            in _cityList) {
                                                          if (model.id
                                                                  .toString() ==
                                                              newValue) {
                                                            txt_city.text =
                                                                model.name;
                                                            break;
                                                          }
                                                        }
                                                      }
                                                    });
                                                  },
                                                  items: _cityList.map((model) {
                                                    return DropdownMenuItem(
                                                      value:
                                                          model.id.toString(),
                                                      child: Text(
                                                        model.name.toString(),
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ),
                                            );
                                          },
                                        )),
                                  )
                                : Container(),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Birth Date',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                // Text(
                                //   '*',
                                //   textAlign: TextAlign.start,
                                //   style: TextStyle(
                                //       color: AppColors.btnPinkColor,
                                //       fontFamily: 'segoe-ui',
                                //       fontWeight: FontWeight.w600),
                                // ),
                              ],
                            ),
                            TextFormField(
                              controller: txt_dob,
                              readOnly: true,
                              //set it true, so that user will not able to edit text
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(1960),
                                    //DateTime.now() - not to allow to choose before today.
                                    lastDate: DateTime.now());
                                if (pickedDate != null) {
                                  print(
                                      pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                                  String formattedDate =
                                      DateFormat('yyyy-MM-dd')
                                          .format(pickedDate);
                                  print(
                                      "formattedDate"); //formatted date output using intl package =>  2021-03-16
                                  //you can implement different kind of Date Format here according to your requirement

                                  setState(() {
                                    txt_dob.text =
                                        formattedDate; //set output date to TextField value.
                                  });
                                } else {
                                  print("Date is not selected");
                                }
                              },
                              style: TextStyle(
                                color: AppColors.textColor,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w300,
                                fontSize: 16,
                              ),

                              decoration: InputDecoration(
                                  suffixIcon: Icon(
                                    Icons.date_range,
                                    color: AppColors.btnPinkColor,
                                    size: 20,
                                  ),
                                  labelText: "yyyy-MM-dd",
                                  labelStyle: TextStyle(
                                    color: AppColors.textSignUpGrey,
                                    fontSize: 15,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColors.textSignUpGrey,
                                    ),
                                    //  when the TextFormField in unfocused
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColors.textSignUpGrey,
                                    ),
                                    //  when the TextFormField in focused
                                  ),
                                  border: const UnderlineInputBorder()),
                              keyboardType: TextInputType.text,
                              obscureText: false,
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            TextButton(
                              onPressed: () {
                                // Navigator.push(context, MaterialPageRoute(
                                //   builder: (BuildContext context) =>
                                //       Dashboard(),),);
                              },
                              child: InkWell(
                                onTap: () {
                                  FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                      'editprofileSn_changepwd_btn_click',
                                      'EditProfileScreen',
                                      'EditProfileScreen Change Password Button Click');
                                  FirebaseAnalyticsGA4().setCurrentScreen(
                                      "ChangePasswordScreen",
                                      "EditProfileScreen");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const ChangePassword()),
                                  );
                                },
                                child: Text(
                                  "CHANGE PASSWORD",
                                  style: TextStyle(
                                      color: AppColors.btnPinkColor,
                                      fontFamily: 'segoe',
                                      decoration: TextDecoration.underline,
                                      fontSize: 14),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // RaisedButton(
                                //   onPressed: () {
                                //     Navigator.push(
                                //       context,
                                //       MaterialPageRoute(
                                //         builder: (BuildContext context) =>
                                //             Dashboard(),
                                //       ),
                                //     );
                                //   },
                                //   color: AppColors.cancelBtnBg,
                                //   padding: EdgeInsets.symmetric(horizontal: 40),
                                //   elevation: 2,
                                //   shape: RoundedRectangleBorder(
                                //       borderRadius: BorderRadius.circular(6)),
                                //   child: Text(
                                //     "CANCEL",
                                //     style: TextStyle(
                                //         fontSize: 16,
                                //         fontFamily: 'segoe',
                                //         letterSpacing: 2.2,
                                //         color: Colors.white),
                                //   ),
                                // ),

                                TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: AppColors.cancelBtnBg,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 40),
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6)),
                                  ),
                                  onPressed: () {
                                    FirebaseAnalyticsGA4().setCurrentScreen(
                                        "DashboardScreen", "EditProfileScreen");
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            const Dashboard(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "CANCEL",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: 'segoe',
                                        letterSpacing: 2.2,
                                        color: Colors.white),
                                  ),
                                ),

                                const SizedBox(
                                  width: 8,
                                ),

                                TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: AppColors.btnPinkColor,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 40),
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6)),
                                  ),
                                  onPressed: () {
                                    if (_formKey.currentState!.validate() &&
                                        EmailValidator.validate(
                                            txt_email.text) &&
                                        txt_email.text.isNotEmpty &&
                                        txt_mobile.text.isNotEmpty &&
                                        txt_mobile.text.trim().length == 10) {
                                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                          'editprofileSn_submit_btn_click',
                                          'EditProfileScreen',
                                          'EditProfileScreen Submit Button Click');
                                      UpdateProfileCalled();
                                      print("successful");
                                      return;
                                    } else if (txt_email.text.isEmpty) {
                                      Fluttertoast.showToast(
                                        msg: 'Please enter your email',
                                        gravity: ToastGravity.CENTER,
                                        toastLength: Toast.LENGTH_SHORT,
                                      );
                                    } else if (txt_email.text.isNotEmpty &&
                                        !EmailValidator.validate(
                                            txt_email.text)) {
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
                                    } else if (txt_mobile.text.trim().length !=
                                        10) {
                                      Fluttertoast.showToast(
                                        msg:
                                            'Please enter your 10 digit mobile number',
                                        gravity: ToastGravity.CENTER,
                                        toastLength: Toast.LENGTH_SHORT,
                                      );
                                    }
                                  },
                                  child: const Text(
                                    "SUBMIT",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: 'segoe',
                                        letterSpacing: 2.2,
                                        color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            
                            InkWell(
                              onTap: () {
                                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                    'editprofileSn_delete_account_btn_click',
                                    'EditProfileScreen',
                                    'EditProfileScreen Delete account Button Click');

                                showDeleteAccountDialog(context, () {
                                  // 👇 Place your API call for delete account here
                                  apiCallForDeleteMyAccount();
                                });
                              },
                              child: Text(
                                "Delete my Destinatin Kolhapur account",
                                style: TextStyle(
                                    color: AppColors.btnPinkColor,
                                    fontFamily: 'segoe',
                                    decoration: TextDecoration.underline,
                                    fontSize: 14),
                              ),
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _showCupertinoModalSheet() {
    try {
      showCupertinoModalPopup(
        context: context,
        builder: (BuildContext context) => CupertinoActionSheet(
          title: const Text('{AppLocalizations.of(context).lbl_actions}'),
          actions: [
            CupertinoActionSheetAction(
              child: Text(
                'Take picture',
                style: TextStyle(
                  color: AppColors.profileSettingText,
                  fontSize: 22,
                  fontFamily: 'OpenSans',
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () async {
                imageSelector(context, "camera");
                Navigator.pop(context);
                setState(() {});
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Choose from gallery',
                style: TextStyle(
                  color: AppColors.profileSettingText,
                  fontSize: 22,
                  fontFamily: 'OpenSans',
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () async {
                imageSelector(context, "gallery");
                Navigator.pop(context);
                setState(() {});
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Remove Image',
                style: TextStyle(
                  color: AppColors.profileSettingText,
                  fontSize: 22,
                  fontFamily: 'OpenSans',
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () async {
                Navigator.pop(context);
                setState(() {});
              },
            )
          ],
          cancelButton: CupertinoActionSheetAction(
            child: Text('Cancel',
                style: TextStyle(color: Theme.of(context).primaryColor)),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      );
    } catch (e) {
      print(
          "Exception - profile_edit_screen.dart - _showCupertinoModalSheet():$e");
    }
  }

  //********************** IMAGE PICKER
  Future imageSelector(BuildContext context, String pickerType) async {
    XFile? imageFile2;

    switch (pickerType) {
      case "gallery":
        // imageFile2 = await ImagePicker()
        //     .pickImage(source: ImageSource.gallery, imageQuality: 90);
        XFile image = await imagePicker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 50,
        );
        selectedImage = File(image.path);
        setState(() {});
        break;
      case "camera": // CAMERA CAPTURE CODE
        // imageFile2 = await ImagePicker()
        //     .pickImage(source: ImageSource.camera, imageQuality: 90);
        // XFile? _selectedImage = await ImagePicker().pickImage(
        //     source: ImageSource.camera, maxHeight: 1200, maxWidth: 1200);
        // File imageFile = File(_selectedImage?.path);
        XFile image = await imagePicker.pickImage(
          source: ImageSource.camera,
          imageQuality: 50,
        );
        selectedImage = File(image.path);

        // selectedImage = image;
        setState(() {});
        break;
    }

    if (selectedImage != null) {
      // selectedImage = selectedImage.path;
      print("You selected  image : $selectedImage");
      // File imageFile = File(imageFile2.path);
      // setState(() async {
      print("SELECTED IMAGE PICK   ${selectedImage.toString()}");
      // });
    } else {
      print("You have not taken image");
    }
  }

  Future UpdateProfileCalled1() async {
    showLoader(context);

    print(_userModel.data.userSessionToken);
    print(_userModel.data.id);
    print(txt_userName.text);
    print(txt_address.text);
    print(txt_city.text);
    print(txt_state.text);
    print(txt_dob.text);
    print(txt_mobile.text);
    var url = Uri.parse(update_profile); // final List<EventList> data;
    try {
      var response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
          },
          body: jsonEncode({
            "session_token": _userModel.data.userSessionToken,
            "name": txt_userName.text,
            "address": txt_address.text,
            "city": txt_city.text,
            "dob": txt_dob.text,
            "phone": txt_mobile.text,
            "state": txt_state.text,
            "device_id": _deviceId, //long.toString();
            "email": txt_email.text,
            'profile_pic': selectedImage != null
                ? await MultipartFile.fromFile(selectedImage.path.toString())
                : null,
          }));
      print(response.body.toString());
      if (200 == response.statusCode) {
        final jsonResponse = json.decode(response.body.toString());
        LoginCallBackModelOTP model =
            LoginCallBackModelOTP.fromJson(jsonResponse);
        Navigator.pop(context);
        showToast(model.message);
        UserPreferences.setUserModelData(model);
        Map<String, dynamic> map =
            json.decode(UserPreferences.getUserModelData()!);
        print('Map = $map');
        UserPreferences.setUserLogin(true);
        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setBool("Logged_IN", true);
        FirebaseAnalyticsGA4()
            .setCurrentScreen("DashboardScreen", "EditProfileScreen");
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) => const Dashboard()));
      } else if (500 == response.statusCode) {
        Navigator.pop(context);
        final jsonResponse = json.decode(response.body.toString());
        showToast("Something went wrong");
      } else {
        //  isLoading = false;
        print('Map = $response');
        Navigator.pop(context);
        return showToast("Oops!,Please try again later");
      }
    } catch (e) {
      // isLoading = false;

      Navigator.pop(context);
      print(e);
    }
  }

  Future<dynamic> UpdateProfileCalled() async {
    print(_userModel.data.userSessionToken);
    print(txt_userName.text);
    print(txt_address.text);
    print(txt_city.text);
    print(txt_dob.text);
    print(txt_mobile.text);
    print(txt_state.text);
    print(_deviceId);
    print(txt_email.text);
    // print(selectedImage.path);

    showLoader(context);
    var url = Uri.parse(update_profile);

    try {
      showLoader(context);
      Response response;
      var dio = Dio();
      var formData = FormData.fromMap({
        "session_token": _userModel.data.userSessionToken,
        "name": txt_userName.text,
        "address": txt_address.text,
        "city": txt_city.text,
        "dob": txt_dob.text,
        "phone": txt_mobile.text,
        "state": txt_state.text,
        "device_id": _deviceId, //long.toString();
        "email": txt_email.text,
        'profile_pic': selectedImage != null
            ? await MultipartFile.fromFile(selectedImage.path.toString())
            : null,
      });
      print('G1--->$formData');
      print(url);
      response = await dio.post('$url', data: formData, options: Options());
      Navigator.of(context).pop();
      if (response.statusCode == 200) {
        print('Add Document:---> $response');
        final jsonResponse = json.decode(response.toString());
        LoginCallBackModelOTP model =
            LoginCallBackModelOTP.fromJson(jsonResponse);
        Navigator.pop(context);
        showToast(model.message);
        UserPreferences.setUserModelData(model);
        Map<String, dynamic> map =
            json.decode(UserPreferences.getUserModelData()!);
        print('Map = $map');
        UserPreferences.setUserLogin(true);
        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setBool("Logged_IN", true);
        FirebaseAnalyticsGA4()
            .setCurrentScreen("DashboardScreen", "EditProfileScreen");
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) => const Dashboard()));
      } else {
        print("Failure");
      }
    } catch (e) {
      print("Exception - makeProductRequest(): $e");
    }
  }

  Future getStateListAPIClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        // var map = new Map<String, dynamic>();
        // map["language_id"] = "1" ;

        // print(' API Url:----> $states');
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

        // print(' API Url:----> $city');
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

//Function add for delete my account...G1
  void showDeleteAccountDialog(BuildContext context, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Delete Account"),
          content: const Text("Are you sure you want to delete your account?"),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop(); // close dialog
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text("Delete",
                  style: TextStyle(
                    color: AppColors.appBarColor,
                    fontSize: 16,
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.w600,
                  )),
              onPressed: () {
                Navigator.of(context).pop(); // close dialog
                onConfirm(); // call delete API
              },
            ),
          ],
        );
      },
    );
  }

//Function add for delete my account api call...G1
  Future<dynamic> apiCallForDeleteMyAccount() async {
    // print(selectedImage.path);

    showLoader(context);
    var url = Uri.parse(updateUserActiveDactive);

    try {
      showLoader(context);
      Response response;
      var dio = Dio();
      var formData = FormData.fromMap({
        "session_token": _userModel.data.userSessionToken,
        "user_id": _userModel.data.id,
        "is_active": 1,
      });
      print('G1--->$formData');
      print(url);
      response = await dio.post('$url', data: formData, options: Options());
      Navigator.of(context).pop();
      if (response.statusCode == 200) {
        print('Add Document:---> $response');
        final jsonResponse = json.decode(response.toString());
        LoginCallBackModelOTP model =
            LoginCallBackModelOTP.fromJson(jsonResponse);
        Navigator.pop(context);
        showToast(model.message);
        UserPreferences.setUserLogin(false);
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (BuildContext context) => const SplashScreen()));
      } else {
        print("Failure");
      }
    } catch (e) {
      print("Exception - makeProductRequest(): $e");
    }
  }
}
