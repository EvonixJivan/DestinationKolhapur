import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_ways_to_travel.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/card_WaysToTravel.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import '../../../util/app_util.dart';

class WaysToTravel extends StatefulWidget {
  const WaysToTravel({Key? key}) : super(key: key);

  @override
  State<WaysToTravel> createState() => _WaysToTravelState();
}

class _WaysToTravelState extends State<WaysToTravel> {
  final NetworkUtil _networkUtils = NetworkUtil();
  List<WaysToTravelList> TravelList = List.empty(growable: true);
  @override
  void initState() {
    waysToTravelAPIClicked();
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
            'Ways To Travel',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.textColor,
                fontFamily: 'segoe-ui',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                wordSpacing: 0.9),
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
            padding: const EdgeInsets.fromLTRB(20, 22, 10, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ways To Reach Kolhapur',
                  style: TextStyle(
                      fontFamily: 'segoe-ui',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      letterSpacing: 0.32,
                      color: AppColors.titleColor),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    SizedBox(
                      width: SizeConfig.widthMultiplier * 85,
                      child: Text(
                        'Kolhapur is a major city in the state of Maharashtra. It has its own airport and railway station and is easily accessible from all across India by road, rail and air. Here is how to reach Kolhapur:',
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            // fontWeight: FontWeight.w400,
                            fontSize: 16,
                            overflow: TextOverflow.ellipsis,
                            color: AppColors.titleColor,
                            letterSpacing: 0.32),
                        textAlign: TextAlign.left,
                        maxLines: 5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 15, 15, 0),
                    child: TravelList.isNotEmpty
                        ? ListView(
                            primary: false,
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.vertical,
                            children: TravelList.map((model) {
                              return CardWaysTOTravel(
                                title: model.title ?? "BY AIR",
                                description: model.description ?? "Description",
                                btnText: model.button_name ?? "BOOK A TICKET",
                              );
                            }).toList())
                        : showNoDataText(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future waysToTravelAPIClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        //
        // map[""] = '';

        print(' API Url:----> $way_to_travel');
        showLoader(context);
        _networkUtils.get(Uri.parse(way_to_travel)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            WaysToTravelCallBack waysToTravelListApiCallBack =
                WaysToTravelCallBack.fromJson(res);
            if (waysToTravelListApiCallBack.result != null) {
              if (waysToTravelListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  TravelList = waysToTravelListApiCallBack.data;
                  print('TravelList[0].title ------->');
                  print(TravelList[0].title.toString());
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
