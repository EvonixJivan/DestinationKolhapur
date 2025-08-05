import 'dart:io';

import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/ui_web_view_by_air.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/ui_web_view_by_air_iOS.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

class CardWaysTOTravel extends StatefulWidget {
  final String title;
  final String description;
  final String btnText;

  const CardWaysTOTravel({
    Key? key,
    required this.title,
    required this.description,
    required this.btnText,
  }) : super(key: key);

  @override
  _CardWaysTOTravelState createState() => _CardWaysTOTravelState();
}

class _CardWaysTOTravelState extends State<CardWaysTOTravel> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: SizeConfig.widthMultiplier * 80,
                child: Text(
                  widget.title,
                  style: TextStyle(
                      fontFamily: 'segoe-ui',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      overflow: TextOverflow.ellipsis,
                      color: AppColors.pink_title,
                      letterSpacing: 0.32),
                  textAlign: TextAlign.left,
                  maxLines: 5,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              SizedBox(
                width: SizeConfig.widthMultiplier * 85,
                child: Text(
                  widget.description,
                  style: TextStyle(
                      fontFamily: 'segoe-ui',
                      fontWeight: FontWeight.w400,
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
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 15),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (widget.title.contains("BY AIR")) {
                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                          'cardWaysTravelSn_byair_btn_click',
                          'CardWaysToTravelScreen',
                          'CardWaysToTravelScreen by air button Click');
                      _launchURL_AIR1();
                    } else if (widget.title.contains("BY TRAIN")) {
                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                          'cardWaysTravelSn_bytrain_btn_click',
                          'CardWaysToTravelScreen',
                          'CardWaysToTravelScreen by train button Click');
                      _launchURL_Train_Url();
                    } else if (widget.title.contains("BY ROAD")) {
                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                          'cardWaysTravelSn_byroad_btn_click',
                          'CardWaysToTravelScreen',
                          'CardWaysToTravelScreen by road button Click');
                      _launchURL_Road();
                    }
                  },
                  style:
                      ElevatedButton.styleFrom(backgroundColor: AppColors.btnPinkColor),
                  child: Text(
                    widget.btnText,
                    style: const TextStyle(
                        letterSpacing: 0.8,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Color(0xFFFFFFFF)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  _launchURL_AIR() async {
    const url = 'https://www.flightradar24.com/data/airports/klh';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  _launchURL_AIR1() async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("ByAirWebViewScreen", "CardWaysTOTravelScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ByAirWebView(title: '', url: '')),
      );
    } else {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("ByAirWebViewIOSScreen", "CardWaysTOTravelScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ByAirWebViewIOS(title: '', url: '')),
      );
    }
  }

  _launchURL_Train_Url() async {
    const url =
        // 'https://democheck.in/kolhapur_tourism/Kolhapur%20Railway%20Time.pdf';
        '${base_url_main}Kolhapur%20Railway%20Time.pdf';
    if (Platform.isIOS) {
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'Could not launch $url';
      }
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PDFScreen(path: url),
        ),
      );
    }
  }

  _launchURL_Road() async {
    const url =
        // 'https://www.kolhapurtourism.org/wp-content/uploads/2021/09/Document-17.pdf';
        'https://www.redbus.in/';
    if (Platform.isIOS) {
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'Could not launch $url';
      }
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PDFScreen(path: url),
        ),
      );
    }
  }
}

class PDFScreen extends StatefulWidget {
  final String path;

  const PDFScreen({Key? key, required this.path}) : super(key: key);

  @override
  _PDFScreenState createState() => _PDFScreenState();
}

class _PDFScreenState extends State<PDFScreen> with WidgetsBindingObserver {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.btnPinkColor,
          title: const Text(
            "Document",
            // style: TextStyle(color: Colors.black),
          ),
          // actions: <Widget>[
          //   IconButton(
          //     icon: Icon(
          //       Icons.share,
          //       // color: Colors.black,
          //     ),
          //     onPressed: () {},
          //   ),
          // ],
        ),
        body: SfPdfViewer.network(
          widget.path,
          key: _pdfViewerKey,
        ));
  }
}
