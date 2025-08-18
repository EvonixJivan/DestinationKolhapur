import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_stay_at_kolhapur.dart';
import 'package:kolhapur_tourism/ui/stay_at_kolhapur/ui_web_view_stay_at_kolhapur.dart';
import 'package:kolhapur_tourism/ui/stay_at_kolhapur/ui_web_view_stay_at_kolhapur_iOS.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

import '../../../util/app_util.dart';

class StayAtKolhapur extends StatefulWidget {
  const StayAtKolhapur({Key? key}) : super(key: key);

  @override
  State<StayAtKolhapur> createState() => _StayAtKolhapurState();
}

class _StayAtKolhapurState extends State<StayAtKolhapur> {
  final NetworkUtil _networkUtil = NetworkUtil();
  List<ReastuarantList> _restuarantList = List.empty(growable: true);

  @override
  void initState() {
    RestuarantListAPIClicked();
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
            'Stay At Kolhapur',
            textAlign: TextAlign.left,
            style: TextStyle(
                color: AppColors.textColor,
                fontFamily: 'segoe-ui',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: 0.9),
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
          child: Column(
            children: [
              // Padding(
              //   padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              //   child: _restuarantList.length > 0
              //       ? ListView(
              //           primary: false,
              //           shrinkWrap: true,
              //           padding: EdgeInsets.zero,
              //           scrollDirection: Axis.vertical,
              //           children: _restuarantList.map((model) {
              // return CardStayAtKolhapur(
              //               Name:
              //                   model.name != null ? model.name : 'HOTEL  ATRIA',
              //               CName: model.name != null || model.name.isEmpty
              //                   ? model.website
              //                   : 'www.hotelatria.com',
              //               email: model.name != null
              //                   ? model.email
              //                   : 'info@hotelatria.com',
              //               contact:
              //                   model.name != null ? model.phone : '9988776655',
              //             );
              //           }).toList())
              //       : showNoDataText(),
              // ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                child: GridView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 1,
                    crossAxisSpacing: 1,
                  ),
                  itemCount: _restuarantList.length,
                  itemBuilder: (context, index) {
                    return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                          side: BorderSide(
                            color: AppColors.btnPinkColor,
                            width: 0.5,
                          ),
                        ),
                        // color: AppColors.btnPinkColor,
                        child: InkWell(
                            onTap: () {
                              FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                  'dashboardSn_image_click',
                                  'stay at kolhapur',
                                  'stay at kolhapur image link Click');
                              _launchURL_Website(_restuarantList[index].website);
                            },
                            child: _restuarantList[index].logo_url == null ||
                                    _restuarantList[index].logo_url == ''
                                ? Container(
                                    decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    image: DecorationImage(
                                        image: AssetImage(
                                            AppAssetsConstants.noImage),
                                        fit: BoxFit.contain),
                                  ))
                                : CachedNetworkImage(
                                    imageUrl: _restuarantList[index].logo_url,
                                    fit: BoxFit.contain,
                                    placeholder: (context, url) => const Center(
                                        child: CircularProgressIndicator()),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        image: DecorationImage(
                                            image: AssetImage(
                                                AppAssetsConstants.noImage),
                                            fit: BoxFit.contain),
                                      ),
                                    ),
                                  )));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future RestuarantListAPIClicked() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        //
        // map[""] = '';

        // print(map);
        print(' API Url:----> $restaurant_details');
        showLoader(context);
        _networkUtil.get(Uri.parse(restaurant_details)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            ReastuarantListCallBack restuarantListApiCallBack =
                ReastuarantListCallBack.fromJson(res);
            if (restuarantListApiCallBack.result != null) {
              if (restuarantListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _restuarantList = restuarantListApiCallBack.data;
                  print('_homeChefList[0].title ------->');
                  print(_restuarantList[0].name.toString());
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

  _launchURL_Website(String logoURL) async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4().setCurrentScreen(
          "StayAtKolhapurMailWebView", "CardStayAtKolhapurScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => StayAtKolhapurMailWebView(
                title: 'Stay At Kolhapur', url: logoURL)),
      );
    } else {
      FirebaseAnalyticsGA4().setCurrentScreen(
          "StayAtKolhapurMailWebViewIOS", "CardStayAtKolhapurScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => StayAtKolhapurMailWebViewIOS(
                title: 'Stay At Kolhapur', url: logoURL)),
      );
    }
  }
}
