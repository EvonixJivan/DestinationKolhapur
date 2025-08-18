import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/ui/Dashboard/ui_home_screen.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanNew.dart';

import 'package:kolhapur_tourism/ui/HelpAndSupport/ui_help_and_support.dart';
import 'package:kolhapur_tourism/ui/Profile/ui_edit_profile.dart';
import 'package:kolhapur_tourism/ui/emegency_services/ui_emergency_services.dart';
import 'package:kolhapur_tourism/ui/kolhapur_darshan/crd_kolhapur_darshan.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';

class KolhapurDarshan extends StatefulWidget {
  const KolhapurDarshan({Key? key}) : super(key: key);

  @override
  _KolhapurDarshanState createState() => _KolhapurDarshanState();
}

class _KolhapurDarshanState extends State<KolhapurDarshan> {
  late cs.CarouselSlider carouselSlider;
  late CarouselController carouselController;
  final NetworkUtil _networkUtil = NetworkUtil();
  List<AgentList> kolhapurDarshanList = List.empty(growable: true);
  final bool _isLogin = false;
  late String _deviceId = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    UserPreferences.init();

    if (UserPreferences.getDeviceId() != null) {
      _deviceId = UserPreferences.getDeviceId()!;
    } else {
      _deviceId = '';
    }

    getKolhapurDarshanList();
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: AppColors.btnTextColor,
        // appBar: AppBar(
        //   actions: <Widget>[
        //     Expanded(
        //       child: Padding(
        //           padding: const EdgeInsets.only(left: 6.0),
        //           child: Center(
        //             child: Image.asset(
        //               AppAssetsConstants.KTLogo,
        //               height: 19,
        //
        //               fit: BoxFit.cover,
        //             ),
        //           )),
        //     ),
        //     Expanded(child: Text('')),
        //     Padding(
        //       padding: const EdgeInsets.all(8.0),
        //       child: Expanded(
        //         flex: 1,
        //         child: Row(
        //           children: [
        //             // Stack(
        //             //   children: <Widget>[
        //             //     Center(
        //             //       child: Image.asset(
        //             //         AppAssetsConstants.notification_icon,
        //             //         width: 35,
        //             //         height: 40,
        //             //       ),
        //             //     ),
        //             //   ],
        //             // ),
        //             InkWell(
        //               onTap: ()
        //               {
        //                 Navigator.push(
        //                   context,
        //                   MaterialPageRoute(
        //                       builder: (context) => EmergencyServices()),
        //                 );
        //               },
        //               child: Container(
        //                 width: 35.0,
        //                 height: 35.0,
        //                 decoration: BoxDecoration(
        //                     color: AppColors.pink_circle, shape: BoxShape.circle),
        //                 child: Center(
        //                   child: Text(
        //                     'SOS',
        //                     style: TextStyle(
        //                         fontSize: 12,
        //                         fontWeight: FontWeight.w900,
        //                         color: AppColors.btnTextColor),
        //                   ),
        //                 ),
        //               ),
        //             ),
        //             _isLogin
        //                 ? Padding(
        //               padding: const EdgeInsets.only(left: 5.0),
        //               child: Container(
        //                 width: 35.0,
        //                 height: 35.0,
        //                 decoration: BoxDecoration(
        //                     color: AppColors.blue_circle,
        //                     shape: BoxShape.circle),
        //                 child: Center(
        //                   child: TextButton(
        //                       onPressed: () {
        //                         showMenu(
        //                             context: context,
        //                             position: RelativeRect.fromLTRB(
        //                                 100, 90, 0, 40),
        //                             items: [
        //                               PopupMenuItem<String>(
        //                                 value: 'share',
        //                                 child: Row(
        //                                   children: [
        //                                     Image.asset(AppAssetsConstants.profile_dash,
        //                                       height: 35,
        //                                       width: 35,
        //                                       fit: BoxFit.fill,),
        //                                     SizedBox(
        //                                       width: 5,
        //                                     ),
        //                                     TextButton(
        //                                       onPressed: () {
        //                                         Navigator.push(
        //                                           context,
        //                                           MaterialPageRoute(
        //                                             builder: (BuildContext
        //                                             context) =>
        //                                                 EditProfile(),
        //                                           ),
        //                                         );
        //                                       },
        //                                       child: Text(
        //                                         'Profile Settings',
        //                                         style: TextStyle(
        //                                             fontSize: 15,
        //                                             color: AppColors
        //                                                 .textColor,
        //                                             fontFamily:
        //                                             'segoe-ui',
        //                                             fontWeight:
        //                                             FontWeight.w500),
        //                                       ),
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ),
        //                               PopupMenuItem<String>(
        //                                 child: Row(
        //                                   children: [
        //                                     Image.asset(AppAssetsConstants.help_dash,
        //                                         height: 35,
        //                                         width: 35),
        //                                     SizedBox(
        //                                       width: 5,
        //                                     ),
        //                                     TextButton(
        //                                       child :  Text('Help & Support',
        //                                         style: TextStyle(
        //                                             fontSize: 15,
        //                                             color:
        //                                             AppColors.textColor,
        //                                             fontFamily: 'segoe-ui',
        //                                             fontWeight:
        //                                             FontWeight.w500),
        //                                       ), onPressed: () {
        //                                       Navigator.push(
        //                                         context,
        //                                         MaterialPageRoute(
        //                                             builder: (context) =>
        //                                                 HelpAndSupport()),
        //                                       );
        //                                     },
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ),
        //                               PopupMenuItem<String>(
        //                                 child: Row(
        //                                   children: [
        //                                     Image.asset(AppAssetsConstants.logout,
        //                                         height: 35,
        //                                         width: 35),
        //                                     SizedBox(
        //                                       width: 5,
        //                                     ),
        //                                     TextButton(
        //                                       child :  Text('Logout',
        //                                         style: TextStyle(
        //                                             fontSize: 15,
        //                                             color:
        //                                             AppColors.textColor,
        //                                             fontFamily: 'segoe-ui',
        //                                             fontWeight:
        //                                             FontWeight.w500),
        //                                       ), onPressed: () {
        //                                       showAlert();
        //                                     },
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ),
        //                             ]);
        //                       },
        //                       child: _isLogin
        //                           ? Container(
        //                         child: Icon(
        //                             Icons.account_circle_rounded),
        //                       )
        //                           : Text(
        //                         '',
        //                         style: TextStyle(
        //                             fontSize: 12,
        //                             fontWeight: FontWeight.w900,
        //                             color: AppColors.btnTextColor),
        //                       )),
        //                 ),
        //               ),
        //             )
        //                 : Padding(
        //               padding: const EdgeInsets.only(left: 5.0),
        //               child: Container(
        //                 width: 35.0,
        //                 height: 35.0,
        //                 decoration: BoxDecoration(
        //                     color: AppColors.blue_circle,
        //                     shape: BoxShape.circle),
        //                 child: Center(
        //                   child: TextButton(
        //                       onPressed: () {
        //                         showMenu(
        //                             context: context,
        //                             position: RelativeRect.fromLTRB(
        //                                 100, 90, 0, 40),
        //                             items: [
        //                               PopupMenuItem<String>(
        //                                 child: Row(
        //                                   children: [
        //                                     Image.asset(AppAssetsConstants.help_dash,
        //                                         height: 35,
        //                                         width: 35),
        //                                     SizedBox(
        //                                       width: 5,
        //                                     ),
        //                                     TextButton(
        //                                       child :  Text('Help & Support',
        //                                         style: TextStyle(
        //                                             fontSize: 15,
        //                                             color:
        //                                             AppColors.textColor,
        //                                             fontFamily: 'segoe-ui',
        //                                             fontWeight:
        //                                             FontWeight.w500),
        //                                       ), onPressed: () {
        //                                       Navigator.push(
        //                                         context,
        //                                         MaterialPageRoute(
        //                                             builder: (context) =>
        //                                                 HelpAndSupport()),
        //                                       );
        //                                     },
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ),
        //                               PopupMenuItem<String>(
        //                                 child: Row(
        //                                   children: [
        //                                     Image.asset(AppAssetsConstants.logout,
        //                                         height: 35,
        //                                         width: 35),
        //                                     SizedBox(
        //                                       width: 5,
        //                                     ),
        //                                     TextButton(
        //                                       child :  Text('Login',
        //                                         style: TextStyle(
        //                                             fontSize: 15,
        //                                             color:
        //                                             AppColors.textColor,
        //                                             fontFamily: 'segoe-ui',
        //                                             fontWeight:
        //                                             FontWeight.w500),
        //                                       ), onPressed: () {
        //                                       Navigator.push(
        //                                         context,
        //                                         MaterialPageRoute(
        //                                             builder: (context) =>
        //                                                 LoginScreen()),
        //                                       );
        //                                     },
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ),
        //                             ]);
        //                       },
        //                       child: _isLogin
        //                           ? Container(
        //                         child: Icon(
        //                             Icons.account_circle_rounded),
        //                       )
        //                           : Container(
        //                         child: Icon(
        //                             Icons.account_circle_rounded),
        //                       )),
        //                 ),
        //               ),
        //             )
        //           ],
        //         ),
        //       ),
        //     ),
        //   ],
        //   bottom: PreferredSize(
        //       child: Container(
        //         color: AppColors.btnPinkColor,
        //         height: 4.0,
        //       ),
        //       preferredSize: Size.fromHeight(4.0)),
        //   backgroundColor: AppColors.appBarColor,
        // ),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          actions: <Widget>[
            Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Center(
                  child: Image.asset(
                    AppAssetsConstants.KTLogo,
                    height: 19,
                    fit: BoxFit.cover,
                  ),
                )),
            const Expanded(child: Text('')),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // Stack(
                  //   children: <Widget>[
                  //     Center(
                  //       child: Image.asset(
                  //         AppAssetsConstants.notification_icon,
                  //         width: 35,
                  //         height: 40,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  InkWell(
                    onTap: () {
                      FirebaseAnalyticsGA4().setCurrentScreen(
                          "EmergencyServicesScreen", "KolhapurDarshanScreen");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const EmergencyServices()),
                      );
                    },
                    child: Container(
                      width: 35.0,
                      height: 35.0,
                      decoration: BoxDecoration(
                          color: AppColors.pink_circle, shape: BoxShape.circle),
                      child: Center(
                        child: Text(
                          'SOS',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: AppColors.btnTextColor),
                        ),
                      ),
                    ),
                  ),
                  _isLogin
                      ? Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: Container(
                            width: 35.0,
                            height: 35.0,
                            decoration: BoxDecoration(
                                color: AppColors.blue_circle,
                                shape: BoxShape.circle),
                            child: Center(
                              child: TextButton(
                                  onPressed: () {
                                    showMenu(
                                        context: context,
                                        position: const RelativeRect.fromLTRB(
                                            100, 90, 0, 40),
                                        items: [
                                          PopupMenuItem<String>(
                                            value: 'share',
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                  AppAssetsConstants.profile_dash,
                                                  height: 35,
                                                  width: 35,
                                                  fit: BoxFit.fill,
                                                ),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    FirebaseAnalyticsGA4()
                                                        .setCurrentScreen(
                                                            "EditProfileScreen",
                                                            "KolhapurDarshanScreen");
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (BuildContext
                                                                context) =>
                                                            const EditProfile(),
                                                      ),
                                                    );
                                                  },
                                                  child: Text(
                                                    'Profile Setting',
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color:
                                                            AppColors.textColor,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                    AppAssetsConstants.help_dash,
                                                    height: 35,
                                                    width: 35),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                TextButton(
                                                  child: Text(
                                                    'Help & Support',
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color:
                                                            AppColors.textColor,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  onPressed: () {
                                                    FirebaseAnalyticsGA4()
                                                        .setCurrentScreen(
                                                            "HelpAndSupportScreen",
                                                            "KolhapurDarshanScreen");
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              const HelpAndSupport()),
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                    AppAssetsConstants.logout,
                                                    height: 35,
                                                    width: 35),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                TextButton(
                                                  child: Text(
                                                    'Logout',
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color:
                                                            AppColors.textColor,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  onPressed: () {
                                                    showAlert();
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ]);
                                  },
                                  child: _isLogin
                                      ? Container(
                                          child: const Icon(
                                              Icons.account_circle_rounded),
                                        )
                                      : Text(
                                          '',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.btnTextColor),
                                        )),
                            ),
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: Container(
                            width: 35.0,
                            height: 35.0,
                            decoration: BoxDecoration(
                                color: AppColors.blue_circle,
                                shape: BoxShape.circle),
                            child: Center(
                              child: TextButton(
                                  onPressed: () {
                                    showMenu(
                                        context: context,
                                        position: const RelativeRect.fromLTRB(
                                            100, 90, 0, 40),
                                        items: [
                                          PopupMenuItem<String>(
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                    AppAssetsConstants.help_dash,
                                                    height: 35,
                                                    width: 35),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                TextButton(
                                                  child: Text(
                                                    'Help & Support',
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color:
                                                            AppColors.textColor,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  onPressed: () {
                                                    FirebaseAnalyticsGA4()
                                                        .setCurrentScreen(
                                                            "HelpAndSupportScreen",
                                                            "KolhapurDarshanScreen");
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              const HelpAndSupport()),
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                    AppAssetsConstants.logout,
                                                    height: 35,
                                                    width: 35),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                TextButton(
                                                  child: Text(
                                                    'Login',
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color:
                                                            AppColors.textColor,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  onPressed: () {
                                                    FirebaseAnalyticsGA4()
                                                        .setCurrentScreen(
                                                            "LoginScreen",
                                                            "KolhapurDarshanScreen");
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              const LoginScreen()),
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ]);
                                  },
                                  child: _isLogin
                                      ? Container(
                                          child: const Icon(
                                              Icons.account_circle_rounded),
                                        )
                                      : Container(
                                          child: const Icon(
                                              Icons.account_circle_rounded),
                                        )),
                            ),
                          ),
                        )
                ],
              ),
            ),
          ],
          bottom: PreferredSize(
              preferredSize: const Size.fromHeight(4.0),
              child: Container(
                color: AppColors.btnPinkColor,
                height: 4.0,
              )),
          backgroundColor: AppColors.appBarColor,
        ),
        body: Stack(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              child: kolhapurDarshanList.isNotEmpty
                  ? ListView.builder(
                      itemCount: kolhapurDarshanList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return CrdKolhapurDarshan(
                          headintTitle: kolhapurDarshanList[index].text,
                          knowmore: kolhapurDarshanList[index].knowmore,
                          image: kolhapurDarshanList[index].path +
                              '/' +
                              kolhapurDarshanList[index].logo,
                          main_img: kolhapurDarshanList[index].path +
                              '/' +
                              kolhapurDarshanList[index].photo,
                        );
                      },
                    )
                  : const Center(
                      child: Text("No Data Available"),
                    ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          padding: Platform.isAndroid
              ? EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom > 0
                      ? MediaQuery.of(context).viewInsets.bottom
                      : MediaQuery.of(context).padding.bottom > 0
                          ? MediaQuery.of(context).padding.bottom
                          : 10,
                )
              : const EdgeInsets.only(bottom: 5),
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.zero,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: (() async {
                  // if (await Permission.location.request().isGranted) {
                  print("inLocation0");
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DaysPlanNew()),
                  );
                  // } else if (await Permission.location
                  //     .request()
                  //     .isPermanentlyDenied) {
                  //   showToast("Please allow permission");
                  //   await openAppSettings();
                  // } else if (await Permission.location.request().isDenied) {
                  //   showToast("Please allow permission");
                  // }
                }),
                child: SizedBox(
                  height: SizeConfig.heightMultiplier * 5,
                  width: SizeConfig.widthMultiplier * 35,
                  child: Image.asset(AppAssetsConstants.bottom_nav_bar),
                ),
              ),
              const SizedBox(
                width: 34.6,
              ),
              InkWell(
                onTap: () {
                  FirebaseAnalyticsGA4().setCurrentScreen(
                      "DashboardScreen", "KolhapurDarshanScreen");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) => const Dashboard(),
                    ),
                  );
                },
                child: SizedBox(
                  height: SizeConfig.heightMultiplier * 5,
                  width: SizeConfig.widthMultiplier * 7,
                  child: Image.asset(AppAssetsConstants.home_icon),
                ),
              ),
              const SizedBox(
                width: 32,
              ),
              InkWell(
                onTap: () {
                  FirebaseAnalyticsGA4().setCurrentScreen(
                      "KolhapurDarshanScreen", "KolhapurDarshanScreen");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) => const KolhapurDarshan(),
                    ),
                  );
                },
                child: SizedBox(
                  height: SizeConfig.heightMultiplier * 5,
                  width: SizeConfig.widthMultiplier * 35,
                  child: Image.asset(AppAssetsConstants.KTLogo),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void showAlert() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              contentPadding: const EdgeInsets.all(0),
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              content: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Container(
                        decoration: BoxDecoration(
                            //color: Color(0xFFFF0065),
                            color: AppColors.btnPinkColor,
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10))),
                        padding: const EdgeInsets.all(15),
                        child: const Text(
                          'Logout',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        )),
                    const Padding(
                      padding: EdgeInsets.only(left: 20, top: 20),
                      child: Text('Are you sure you want to logout?'),
                    ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "CANCEL",
                    style: TextStyle(
                      //color: Colors.red
                      color: AppColors.btnPinkColor,
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    UserPreferences.setUserLogin(false);
                    // btnLogOutClicked('3', _users.userSessionToken);
                    Navigator.pop(context);
                    //   Navigator.pushNamedAndRemoveUntil(context, "/login", (Route<dynamic> route) => false);
                    FirebaseAnalyticsGA4().setCurrentScreen(
                        "HomeScreen", "KolhapurDarshanScreen");
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HomeScreen()));
                  },
                  child: Text(
                    "YES, LOGOUT",
                    style: TextStyle(
//                        color: Colors.red
                      color: AppColors.btnPinkColor,
                    ),
                  ),
                ),

//                 FlatButton(
//                   child: new Text(
//                     "CANCEL",
//                     style: TextStyle(
//                       //color: Colors.red
//                       color: AppColors.btnPinkColor,
//                     ),
//                   ),
//                   onPressed: () {
//                     Navigator.of(context).pop();
//                   },
//                 ),
//                 FlatButton(
//                   child: new Text(
//                     "YES, LOGOUT",
//                     style: TextStyle(
// //                        color: Colors.red
//                       color: AppColors.btnPinkColor,
//                     ),
//                   ),
//                   onPressed: () {
//                     UserPreferences.setUserLogin(false);
//                     // btnLogOutClicked('3', _users.userSessionToken);
//                     Navigator.pop(context);
//                     //   Navigator.pushNamedAndRemoveUntil(context, "/login", (Route<dynamic> route) => false);
//                     Navigator.pushReplacement(context,
//                         MaterialPageRoute(builder: (context) => HomeScreen()));
//                   },
//                 ),
              ],
            );
          });
        });
  }

  Future getKolhapurDarshanList() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        print(' API Url:----> "');
        showLoader(context);
        _networkUtil.get(Uri.parse(kolhapur_heighlight)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            AgentListCallBack ClassApiCallBack =
                AgentListCallBack.fromJson(res);
            if (ClassApiCallBack.success != null) {
              if (ClassApiCallBack.success == "success") {
                Navigator.pop(context);
                setState(() {
                  kolhapurDarshanList = ClassApiCallBack.data;
                  print("classList" +
                      kolhapurDarshanList[0].path +
                      '/' +
                      kolhapurDarshanList[0].photo);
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

class AgentListCallBack {
  String? success;

  List<AgentList> data = List.empty(growable: true);

  AgentListCallBack(this.success, this.data);

  AgentListCallBack.fromJson(Map<String, dynamic> json) {
    success = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => AgentList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = success;
    data['data'] = this.data;
    return data;
  }
}

class AgentList {
  var id;
  var text;
  var knowmore;
  var company_name;
  var status;
  var logo;
  var photo;
  var path;

  AgentList(
    this.id,
    this.text,
    this.knowmore,
    this.company_name,
    this.status,
    this.logo,
    this.photo,
    this.path,
  );

  AgentList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    path = json['path'];
    logo = json['logo'];
    photo = json['photo'];
    text = json['text'];
    knowmore = json['knowmore'];
    company_name = json['company_name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['text'] = text;
    data['path'] = path;
    data['logo'] = logo;
    data['photo'] = photo;
    data['knowmore'] = knowmore;
    data['company_name'] = company_name;
    data['status'] = status;
    return data;
  }
}
