
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanNew.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/ui_make_my_plan.dart';
import 'package:kolhapur_tourism/ui/kolhapur_darshan/ui_kolhapur_darshan.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:permission_handler/permission_handler.dart';


class PlanTrip extends StatefulWidget {
  const PlanTrip({Key? key}) : super(key: key);

  @override
  _PlanTripState createState() => _PlanTripState();
}

class _PlanTripState extends State<PlanTrip> {
  var txt_email = TextEditingController();
  final bool _isLogin = false;
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 25,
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
              Stack(alignment: Alignment.bottomCenter, children: <Widget>[
                Image.asset(
                  AppAssetsConstants.plan_trip,
                  fit: BoxFit.cover,
                  height: 200,
                ),
                Container(
                  color: Colors.black.withOpacity(0.6),
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: RichText(
                      text: const TextSpan(
                        children: <TextSpan>[
                          TextSpan(
                              text: 'Plan Your Trip',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
              // Container(
              //   child: Padding(
              //     padding: EdgeInsets.only(left: 1, right: 1, bottom: 2, top: 10),
              //     child: GridView.count(
              //       crossAxisCount: 2,
              //       childAspectRatio: MediaQuery.of(context).size.width /
              //           (MediaQuery.of(context).size.height / 3),
              //       physics: ScrollPhysics(),
              //       shrinkWrap: true,
              //       children: [
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.calender,
              //           title: 'Days Plan',
              //           color: '0xFFB83058',
              //           screenName: 'plan',
              //         ),
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.plan_trip_logo,
              //           title: 'Customize My Trip',
              //           color: '0xFFC5821E',
              //           screenName: 'plan',
              //         ),
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.wether,
              //           title: 'Weather & Climate',
              //           color: '0xFF41C626',
              //           screenName: 'plan',
              //         ),
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.travel_agent,
              //           title: 'Travel Agents',
              //           color: '0xFF5381EE',
              //           screenName: 'plan',
              //         ),
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.waytotravel,
              //           title: 'Ways To Travel',
              //           color: '0xFFA831CD',
              //           screenName: 'plan',
              //         ),
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.support,
              //           title: 'Help & Support',
              //           color: '0xFFD53A73',
              //           screenName: 'plan',
              //         ),
              //         CrdPlanTrip(
              //           logo: AppAssetsConstants.stay,
              //           title: 'Stay at Kolhapur',
              //           color: '0xFFFFA41D',
              //           screenName: 'plan',
              //         ),
              //         SizedBox(
              //           height: 10,
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
      
              Container(
                height: SizeConfig.heightMultiplier * 28,
                // height: 245,
                margin: const EdgeInsets.only(left: 20, right: 20),
      
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 12, right: 12, bottom: 12, top: 12),
                  child: Card(
                    color: const Color(0xFFB83058),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      side: BorderSide(color: Color(0xFFB83058)),
                    ),
                    child: Container(
                      child: InkWell(
                        onTap: () async {
                          if (Platform.isAndroid) {
                            if (await Permission.location.request().isGranted) {
                              FirebaseAnalyticsGA4().setCurrentScreen(
                                  "DaysPlanNewScreen", "CrdPlanTripScreen");
                              FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                  'crdPlanTripSndaysPlan_icon_click',
                                  'CrdPlanTripScreen',
                                  'CrdPlanTripScreen Days Plan icon Click');
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const DaysPlanNew()),
                              );
                            } else if (await Permission.location
                                .request()
                                .isPermanentlyDenied) {
                              showToast("Please allow permission");
                              await openAppSettings();
                            } else if (await Permission.location
                                .request()
                                .isDenied) {
                              showToast("Please allow permission");
                            }
                          } else {
                            FirebaseAnalyticsGA4().setCurrentScreen(
                                "DaysPlanNewScreen", "CrdPlanTripScreen");
                            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                'crdPlanTripSn_daysplan_icon_click',
                                'CrdPlanTripScreen',
                                'CrdPlanTripScreen Days Plan icon Click');
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const DaysPlanNew()),
                            );
                          }
                        },
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                AppAssetsConstants.calender,
                                height: 100,
                                width: 100,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 2, right: 2, bottom: 2, top: 20),
                                child: Center(
                                  child: Text(
                                    "Days Plan",
                                    textAlign: TextAlign.justify,
                                    style: TextStyle(
                                        fontSize: 21,
                                        fontFamily: 'segoe-ui',
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.btnTextColor),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: SizeConfig.heightMultiplier * 28,
                // height: 245,
                margin: const EdgeInsets.only(left: 20, right: 20),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 12, right: 12, bottom: 12, top: 12),
                  child: Card(
                    color: const Color(0xFFC5821E),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      side: BorderSide(color: Color(0xFFC5821E)),
                    ),
                    child: Container(
                      child: InkWell(
                        onTap: () async {
                          FirebaseAnalyticsGA4().setCurrentScreen(
                              "MakeMyPlanScreen", "CrdPlanTripScreen");
                          FirebaseAnalyticsGA4().sendAnalyticsEvent(
                              'crdPlanTripSn_Customize_icon_click',
                              'CrdPlanTripScreen',
                              'CrdPlanTripScreen Customize My Trip icon Click');
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MakeMyPlan()),
                          );
                        },
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                AppAssetsConstants.plan_trip_logo,
                                height: 100,
                                width: 100,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 2, right: 2, bottom: 2, top: 20),
                                child: Center(
                                  child: Text(
                                    "Customize My Trip",
                                    textAlign: TextAlign.justify,
                                    style: TextStyle(
                                        fontSize: 21,
                                        fontFamily: 'segoe-ui',
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.btnTextColor),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          height: 60,
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.zero,
          ),
          child: Column(
            children: [
              Container(
                color: AppColors.btnPinkColor,
                height: 4.0,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (() async {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (BuildContext context) => DaysPlanNew(),
                      //   ),
                      // );
      
                      if (Platform.isAndroid) {
                        if (await Permission.location.request().isGranted) {
                          FirebaseAnalyticsGA4().setCurrentScreen(
                              "DaysPlanNewScreen", "PlanTripScreen");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const DaysPlanNew()),
                          );
                        } else if (await Permission.location
                            .request()
                            .isPermanentlyDenied) {
                          showToast("Please allow permission");
                          await openAppSettings();
                        } else if (await Permission.location.request().isDenied) {
                          showToast("Please allow permission");
                        }
                      } else {
                        FirebaseAnalyticsGA4().setCurrentScreen(
                            "DaysPlanNewScreen", "PlanTripScreen");
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) => const DaysPlanNew(),
                          ),
                        );
                      }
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
                      FirebaseAnalyticsGA4()
                          .setCurrentScreen("DashboardScreen", "PlanTripScreen");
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
                          "KolhapurDarshanScreen", "PlanTripScreen");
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
            ],
          ),
        ),
      ),
    );
  }
}
