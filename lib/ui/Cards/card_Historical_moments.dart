import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/model_historical_list_call_back.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/ui_historical_Monuments_details.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:url_launcher/url_launcher.dart';

class CardHistoricalMoments extends StatefulWidget {
  final String app_title;
  final String headintTitle;
  final String btnText;
  final String paraText;
  final String subText;
  final String category_id;
  final String map_url;
  final String apple_url;
  final String cat_logo;

  List<MasterImageNew>? masterImagesList = [];
  List<DataNew>? dataList = [];
  List<String>? imageList;
  String imagePhoneIcon = "";

  CardHistoricalMoments({
    Key? key,
    required this.app_title,
    required this.headintTitle,
    required this.btnText,
    required this.paraText,
    required this.subText,
    required this.map_url,
    required this.apple_url,
    required this.cat_logo,
    this.masterImagesList,
    this.imageList,
    this.dataList,
    required this.category_id,
    required this.imagePhoneIcon,
  }) : super(key: key);

  @override
  _CardHistoricalMomentsState createState() => _CardHistoricalMomentsState();
}

class _CardHistoricalMomentsState extends State<CardHistoricalMoments> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {
          FirebaseAnalyticsGA4().setCurrentScreen(
              "HistoricalMonumentsDetailsScreen",
              "CardHistoricalMomentsScreen");
          FirebaseAnalyticsGA4().sendAnalyticsEvent(
              'cardHistoricalMomentsScreenSn_cell_click',
              'CardHistoricalMomentsScreen',
              'CardHistoricalMomentsScreen Top 10 List icon Click');
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => HistoricalMonumentsDetails(
                      app_title: widget.app_title,
                      category_id: widget.category_id,
                      title: widget.headintTitle,
                      description: widget.paraText,
                      masterImagesListNew: widget.masterImagesList,
                      dataList: widget.dataList,
                      map_url: widget.map_url,
                      apple_url: widget.apple_url,
                    )),
          );
        },
        child: Column(
          children: [
            widget.masterImagesList!.isNotEmpty
                ? CarouselSlider.builder(
                    itemCount: widget.masterImagesList!.length,
                    options: CarouselOptions(
                      autoPlay: true,
                      aspectRatio: 2,
                      viewportFraction: 1,
                      enlargeCenterPage: true,
                    ),
                    itemBuilder: (context, index, realIdx) {
                      return Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          image: DecorationImage(
                            image: NetworkImage(
                                '${widget.masterImagesList![index].path}/${widget.masterImagesList![index].image}'),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      );
                    },
                  )
                : Container(),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 0, 0),
              child: Row(
                children: [
                  SizedBox(
                    width: 200,
                    child: Text(
                      widget.headintTitle,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontFamily: "segoe",
                        fontSize: 16,
                        color: AppColors.listTextHeadingColor,
                      ),
                    ),
                  ),
                  const Expanded(child: Text('')),
                  Icon(
                    Icons.my_location,
                    size: 18,
                    color: AppColors.btnPinkColor,
                  ),
                  TextButton(
                    onPressed: () {
                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                          'cardHistoricalMomentsDetailSn_direction_btn_click',
                          'CardHistoricalMomentsScreen',
                          'CardHistoricalMomentsScreen direction button Click');
                      //getDirection(
                      //     'https://maps.google.com/maps?daddr=18.60110,73.7641');
                      //getDirection(widget.map_url);
                      _openMap();
                    },
                    child: Text(
                      widget.btnText,
                      style: TextStyle(
                          color: AppColors.listTextHeadingColor,
                          fontFamily: 'segoe',
                          fontWeight: FontWeight.w800,
                          fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: Text(
                widget.paraText,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: AppColors.listTextParaColor,
                    fontFamily: 'segoe',
                    fontWeight: FontWeight.w400,
                    fontSize: 14),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: Divider(
                color: AppColors.listTextDeviderColor,
                thickness: 0.5,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: Row(
                children: [
                  Image.network(
                    widget.cat_logo,
                    width: SizeConfig.widthMultiplier * 5,
                    height: (SizeConfig.heightMultiplier * 5),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    widget.app_title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontFamily: "segoe",
                      fontSize: 12,
                      color: AppColors.listTextHeadingColor,
                    ),
                  ),
                  const Expanded(child: Text('')),
                  widget.app_title.contains('Shopping Destinations') ||
                          widget.app_title.contains('Food')
                      ? InkWell(
                          onTap: () => launch("tel:${'2345678910'}"),
                          child: Image.asset(
                            widget.imagePhoneIcon,
                            fit: BoxFit.fill,
                            width: SizeConfig.widthMultiplier * 6,
                            height: (SizeConfig.heightMultiplier * 3),
                          ),
                        )
                      : Container(),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  _openMap() async {
    String appleUrl = widget.apple_url;
    String googleUrl = widget.map_url;
    //print("list ------>>>>>>>");
    if (Platform.isIOS) {
      if (await canLaunch(appleUrl)) {
        await launch(
          appleUrl,
        );
      } else {
        if (await canLaunch(googleUrl)) {
          await launch(googleUrl);
        } else {
          throw 'Could not open the map.';
        }
      }
    } else {
      if (await canLaunch(googleUrl)) {
        await launch(googleUrl);
      } else {
        throw 'Could not open the map.';
      }
    }
  }
}
