import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_current_event.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/card_WaysToTravel.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../util/app_util.dart';

class EventScreen extends StatefulWidget {
  List<CurrentEventsList> currentEventListList = List.empty(growable: true);

  EventScreen({required this.currentEventListList, Key? key}) : super(key: key);

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    print("g1---->${widget.currentEventListList[0].image}");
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
            'Important ongoing events',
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
                  itemCount: widget.currentEventListList.length,
                  itemBuilder: (context, index) {
                    return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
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
                                  'DashboardScreen',
                                  'DashboardScreen ${widget.currentEventListList[index].image} link Click');
                              _pdfViewerKey.currentState?.openBookmarkView();
                              var url =
                                  '${widget.currentEventListList[index].pdf}';
                              print(url);
                              print(widget.currentEventListList[index].pdf);
                              if (Platform.isIOS) {
                                _launchURL_Event(url);
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PDFScreen(path: url),
                                  ),
                                );
                              }
                            },
                            child: widget.currentEventListList[index].image ==
                                        null ||
                                    widget.currentEventListList[index].image == ''
                                ? Container(
                                    decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    image: DecorationImage(
                                        image: AssetImage(
                                            AppAssetsConstants.noImage),
                                        fit: BoxFit.contain),
                                  ))
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                  child: CachedNetworkImage(
                                      imageUrl:
                                          widget.currentEventListList[index].image,
                                      fit: BoxFit.contain,
                                      placeholder: (context, url) => const Center(
                                          child: CircularProgressIndicator()),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  AppAssetsConstants.noImage),
                                              fit: BoxFit.contain),
                                        ),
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

  _launchURL_Event(dynamic pdfString) async {
    if (await canLaunch(pdfString)) {
      await launch(pdfString);
    } else {
      throw 'Could not launch $pdfString';
    }
    // }
  }
}
