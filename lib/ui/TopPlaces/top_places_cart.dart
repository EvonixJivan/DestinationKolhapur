import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/ui_historical_moments.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class CrdTopPlaces extends StatelessWidget {
  final String logo;
  final String title;
  final String color;
  final int id;

  const CrdTopPlaces({
    Key? key,
    required this.logo,
    required this.title,
    required this.color,
    required this.id,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Padding(
        padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5, top: 5),
        child: Center(
          child: Card(
            color: Color(int.parse(color)),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(1)),
            ),
            child: Container(
              child: InkWell(
                onTap: () {
                  FirebaseAnalyticsGA4().setCurrentScreen(
                      "HistoricalMomentsScreen", "CrdTopPlacesScreen");
                  FirebaseAnalyticsGA4().sendAnalyticsEvent(
                      'top10ListSn_cell_click',
                      'DashboardScreen',
                      'DashboardScreen Top 10 List $title icon Click');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => HistoricalMoments(
                              title: title,
                              category_id: id,
                            )),
                  );
                },
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(logo, fit: BoxFit.cover, width: 40.0),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 40, right: 40, bottom: 10, top: 10),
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
        ),
      ),
    );
  }
}
