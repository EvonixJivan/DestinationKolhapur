import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/card_historical_moments_details.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/model_historical_list_call_back.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

class HistoricalMonumentsDetails extends StatefulWidget {
  HistoricalMonumentsDetails({
    required this.app_title,
    required this.title,
    required this.description,
    required this.map_url,
    required this.apple_url,
    required this.category_id,
    Key? key,
    required this.masterImagesListNew,
    required this.dataList,
  }) : super(key: key);
  String app_title;
  String title;
  String category_id;
  String description;
  String map_url;
  String apple_url;
  List<MasterImageNew>? masterImagesListNew;
  List<DataNew>? dataList;
  List<String>? imageList;

  @override
  _HistoricalMonumentsDetailsState createState() =>
      _HistoricalMonumentsDetailsState();
}

class _HistoricalMonumentsDetailsState
    extends State<HistoricalMonumentsDetails> {
  final NetworkUtil _networkUtil = NetworkUtil();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // getList();
    print(widget.dataList.toString());
    FirebaseAnalyticsGA4().sendAnalyticsEvent(
        'istoricalMonumentsDetailsSn_top10_icon_click',
        'DashboardScreen',
        'DashboardScreen Top 10 List icon Click');
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            widget.app_title,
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
        body: Stack(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              child: ListView(
                children: [
                  CardHistoricalMomentsDetails(
                    app_title: widget.app_title,
                    headintTitle: widget.title,
                    hours: '',
                    paraText: widget.description,
                    address: 'New Palace, Kolhapur, Maharashtra 416003',
                    image: AppAssetsConstants.historical_momentColor,
                    masterImagesList: widget.masterImagesListNew,
                    dataList: widget.dataList,
                    map_url: widget.map_url,
                    apple_url: widget.apple_url,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
