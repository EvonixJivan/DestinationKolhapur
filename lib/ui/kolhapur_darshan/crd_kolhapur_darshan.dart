import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/kolhapur_darshan/ui_Wev_view_kolhapur_district_map.dart';
import 'package:kolhapur_tourism/ui/kolhapur_darshan/ui_about_kolhapur.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class CrdKolhapurDarshan extends StatefulWidget {
  final String headintTitle;
  String image = "";
  String main_img = "";
  var knowmore;

  CrdKolhapurDarshan({
    Key? key,
    required this.headintTitle,
    required this.image,
    required this.main_img,
    required this.knowmore,
  }) : super(key: key);

  @override
  _CrdKolhapurDarshanState createState() => _CrdKolhapurDarshanState();
}

class _CrdKolhapurDarshanState extends State<CrdKolhapurDarshan> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {
          if (widget.headintTitle.contains("About Kolhapur")) {
            FirebaseAnalyticsGA4().setCurrentScreen(
                "AboutKolhapurScreen", "CrdKolhapurDarshanScreen");
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AboutKolhapur(
                      title: widget.headintTitle,
                      knowMore: widget.knowmore,
                      image: widget.main_img)),
            );
          } else {
            FirebaseAnalyticsGA4().setCurrentScreen(
                "KolhapurDistrictMapScreen", "CrdKolhapurDarshanScreen");
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => KolhapurDistrictMap(
                      title: 'Kolhapur District Tourism Map', url: 'https://www.google.co.in/')),
            );
          }
        },
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: Row(
                children: [
                  Image.network(
                    widget.image,
                    height: (SizeConfig.heightMultiplier * 3),
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0, left: 5),
                    child: Text(
                      widget.headintTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: 'segoe-ui',
                        fontSize: 15,
                        color: AppColors.listTextHeadingColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Image.network(
              widget.main_img,
              height: (SizeConfig.heightMultiplier * 20),
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
