import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_quick_challenges.dart';
import 'package:kolhapur_tourism/ui/quick_challenges/Card_Quick_Challenge.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

import '../../util/app_util.dart';

class QuickChallenge extends StatefulWidget {
  const QuickChallenge({Key? key}) : super(key: key);

  @override
  State<QuickChallenge> createState() => _QuickChallengeState();
}

class _QuickChallengeState extends State<QuickChallenge> {
  final NetworkUtil _networkUtils = NetworkUtil();
  List<QuckChallengesList> QuickChallengeList = List.empty(growable: true);
  @override
  void initState() {
    quickChallengesAPIClicked();
    super.initState();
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
        appBar: AppBar(
          title: Text(
            'QUICK CHALLENGE',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.textColor,
                fontFamily: 'segoe-ui',
                fontWeight: FontWeight.w600,
                fontSize: 18),
          ),
          leading: IconButton(
            icon: Icon(FontAwesomeIcons.chevronLeft,
                color: AppColors.hometextColor, size: 18),
            onPressed: () => Navigator.of(context).pop(),
          ),
          centerTitle: true,
          bottom: PreferredSize(
              preferredSize: const Size.fromHeight(4.0),
              child: Container(
                color: AppColors.btnPinkColor,
                height: 4.0,
              )),
          backgroundColor: AppColors.btnTextColor,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(19, 34, 19, 0),
            child: Column(
              children: [
                // ListView(
                //   shrinkWrap: true,
                //     primary: false,
                //   children: [
                //     CardQuickChallenge(
                //         title: 'Challenge 1',
                //         content:
                //             'Along the High street many buildings have a date stone showing the Construction Date. See how many you can find.',
                //         button: 'I found more than 5'),
                //     CardQuickChallenge(
                //         title: 'Challenge 1',
                //         content:
                //             'Along the High street many buildings have a date stone showing the Construction Date. See how many you can find.',
                //         button: 'I found more than 5'),
                //     CardQuickChallenge(
                //         title: 'Challenge 1',
                //         content:
                //             'Along the High street many buildings have a date stone showing the Construction Date. See how many you can find.',
                //         button: 'I found more than 5'),
                //     CardQuickChallenge(
                //         title: 'Challenge 1',
                //         content:
                //             'Along the High street many buildings have a date stone showing the Construction Date. See how many you can find.',
                //         button: 'I found more than 5'),
                //   ],
                // )
                QuickChallengeList.isNotEmpty
                    ? ListView(
                        primary: false,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.vertical,
                        children: QuickChallengeList.map((model) {
                          return CardQuickChallenge(
                            title: model.title ?? "Challenge 1",
                            content: model.question ??
                                "Along the High street many buildings have a date stone showing the Construction Date. See how many you can find.",
                            button: model.answer ?? "I found more than 5",
                          );
                        }).toList())
                    : showNoDataText(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future quickChallengesAPIClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        // map[""] = '';

        print(' API Url:----> $challenges');
        showLoader(context);
        _networkUtils.get(Uri.parse(challenges)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            QuickChallengesCallBack quickChallengesListApiCallBack =
                QuickChallengesCallBack.fromJson(res);
            if (quickChallengesListApiCallBack.result != null) {
              if (quickChallengesListApiCallBack.result ==
                  AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  QuickChallengeList = quickChallengesListApiCallBack.data;
                  print('TravelList[0].title ------->');
                  print(QuickChallengeList[0].title.toString());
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
