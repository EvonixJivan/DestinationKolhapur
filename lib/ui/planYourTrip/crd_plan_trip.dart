import 'dart:io';

import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/ui/Card_Challenge_For_Kids/ui_challenge_for_kids.dart';
import 'package:kolhapur_tourism/ui/Dashboard/ui_web_view_twitter.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanNew.dart';
import 'package:kolhapur_tourism/ui/HelpAndSupport/ui_help_and_support.dart';
import 'package:kolhapur_tourism/ui/TravelAgent/ui_travel_agent.dart';
import 'package:kolhapur_tourism/ui/quick_challenges/ui_quick_challenge.dart';
import 'package:kolhapur_tourism/ui/stay_at_kolhapur/ui_stay_at_kolhapur.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/ui_ways_to_travel.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../util/app_util.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/ui_make_my_plan.dart';

class CrdPlanTrip extends StatelessWidget {
  final String logo;
  final String title;
  final String color;
  final String screenName;

  const CrdPlanTrip({
    Key? key,
    required this.logo,
    required this.title,
    required this.color,
    required this.screenName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // FirebaseAnalyticsGA4().sendAnalyticsEvent(
    //     'crdPlanTripSn_direction_${title}_icon_click',
    //     'CrdPlanTripScreen',
    //     'CrdPlanTripScreen direction ${title} icon Click');
    return Padding(
      padding: screenName != "home"
          ? const EdgeInsets.only(left: 5, right: 5, bottom: 5, top: 5)
          : const EdgeInsets.all(0),
      child: Center(
        child: Card(
          color: Color(int.parse(color)),
          shape: RoundedRectangleBorder(
            borderRadius: screenName != "home"
                ? const BorderRadius.all(Radius.circular(1))
                : const BorderRadius.all(Radius.circular(5)),
          ),
          child: InkWell(
            onTap: () async {
              if (title.contains("Days Plan")) {
                if (Platform.isAndroid) {
                  if (await Permission.location.request().isGranted) {
                    FirebaseAnalyticsGA4().setCurrentScreen(
                        "DaysPlanNewScreen", "CrdPlanTripScreen");
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'crdPlanTripSndaysPlan_icon_click',
                        'CrdPlanTripScreen',
                        'CrdPlanTripScreen $title icon Click');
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
                      "DaysPlanNewScreen", "CrdPlanTripScreen");
                  FirebaseAnalyticsGA4().sendAnalyticsEvent(
                      'crdPlanTripSn_daysplan_icon_click',
                      'CrdPlanTripScreen',
                      'CrdPlanTripScreen $title icon Click');
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DaysPlanNew()),
                  );
                }
              } else if (title.contains("Customize")) {
                print("G1---");
                //  if(UserPreferences.getUserLogin()==true){
                FirebaseAnalyticsGA4()
                    .setCurrentScreen("MakeMyPlanScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_Customize_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MakeMyPlan()),
                );
                // }
                // else{
                //     showLoginAlertBox(context);
                // }
              } else if (title.contains("Weather")) {
                FirebaseAnalyticsGA4().setCurrentScreen(
                    "WeatherWebUrlScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_Weather_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen direction $title icon Click');
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) =>
                //           WeatherWebUrl(title: title, url: '')),

                // );
                _launchURL_WeatherClimate(context);
              } else if (title.contains("Travel Agent")) {
                FirebaseAnalyticsGA4()
                    .setCurrentScreen("TravelAgentScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_travel_agent_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TravelAgentScreen()),
                );
              } else if (title.contains("Ways To Travel")) {
                FirebaseAnalyticsGA4().setCurrentScreen(
                    "WaysToTravelScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_WaysToTravel_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WaysToTravel()),
                );
              } else if (title.contains("Help & Support")) {
                FirebaseAnalyticsGA4().setCurrentScreen(
                    "HelpAndSupportScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_HelpSupport_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HelpAndSupport()),
                );
              } else if (title.contains("Quick Challenge")) {
                FirebaseAnalyticsGA4().setCurrentScreen(
                    "QuickChallengeScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_QuickChallenge_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuickChallenge()),
                );
              } else if (title.contains("Stay at Kolhapur")) {
                FirebaseAnalyticsGA4().setCurrentScreen(
                    "StayAtKolhapurScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_StayKolhapur_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StayAtKolhapur()),
                );
              } else if (title.contains("Challenges for Kids")) {
                FirebaseAnalyticsGA4().setCurrentScreen(
                    "ChallengeForKidsScreen", "CrdPlanTripScreen");
                FirebaseAnalyticsGA4().sendAnalyticsEvent(
                    'crdPlanTripSn_ChallengesforKids_icon_click',
                    'CrdPlanTripScreen',
                    'CrdPlanTripScreen direction $title icon Click');
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChallengeForKids()),
                );
              } else if (title.contains("Instagram")) {
                _launchURL_Instragram(context);
              }
            },
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    logo,
                    height: 40,
                    width: 40,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20, right: 20, bottom: 10, top: 10),
                    child: Center(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.btnTextColor,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _launchURL_Instragram(BuildContext context) async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("InstragramWebView", "DashboardScreen");

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => TwitterWebView(
                title: 'Instagram',
                url:
                    'https://instagram.com/destinationkop?igshid=MzRlODBiNWFlZA==')),
      );
    } else {
      const url =
          'https://instagram.com/destinationkop?igshid=MzRlODBiNWFlZA==';
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'Could not launch $url';
      }
    }
  }

  _launchURL_WeatherClimate(BuildContext context) async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("WeatherClimate", "DashboardScreen");

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                TwitterWebView(title: 'Weather & Climate', url: weatherWeb)),
      );
    } else {
      const url = weatherWeb;
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'Could not launch $url';
      }
    }
  }

  void showLoginAlertBox(BuildContext context) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              contentPadding: const EdgeInsets.all(0),
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular((10)))),
              title: const Text(
                'Please Login to access this feature',
                style: TextStyle(fontSize: 18),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.pop(context, 'OK');
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("LoginScreen", "CrdPlanTripScreen");
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()));
                  },
                  child: const Text('OK'),
                ),
              ],
            );
          });
        });
  }
}
