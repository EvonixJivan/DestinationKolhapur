import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/NewsAndEvents/ui_news_details.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class CardNewsEvents extends StatefulWidget {
  final String title;
  final String subTitle;
  final String description;
  String image = "";

  CardNewsEvents({
    Key? key,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.image,
  }) : super(key: key);

  @override
  _CardNewsEventsState createState() => _CardNewsEventsState();
}

class _CardNewsEventsState extends State<CardNewsEvents> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              FirebaseAnalyticsGA4().sendAnalyticsEvent(
                  'news_detailsSn_cell_click',
                  'NewsDetailsScreen',
                  'NewsDetailsScreen table view cell Click with title ${widget.subTitle}');
              FirebaseAnalyticsGA4().setCurrentScreen(
                  "NewsDetailsScreen", "CardNewsEventsScreen");
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => NewsDetails(
                    title: widget.title,
                    konwmore: widget.subTitle,
                    descritption: widget.description,
                    images: widget.image,
                  ),
                ),
              );
            },
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: Image.network(
                    widget.image,
                    height: 80,
                    width: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.subTitle,
                      style: const TextStyle(
                        fontSize: 10,
                        fontFamily: 'segoe-ui',
                        // fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      width: SizeConfig.widthMultiplier * 60,
                      child: Text(
                        widget.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            FirebaseAnalyticsGA4().setCurrentScreen(
                                "NewsDetailsScreen", "CardNewsEventsScreen");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (BuildContext context) => NewsDetails(
                                  title: widget.title,
                                  konwmore: widget.subTitle,
                                  descritption: widget.description,
                                  images: widget.image,
                                ),
                              ),
                            );
                          },
                          child: Text(
                            'Read More..',
                            style: TextStyle(
                                color: AppColors.btnPinkColor,
                                fontFamily: 'segoe',
                                fontSize: 10),
                          ),
                        ),
                        // SizedBox(width:140),
                        // IconButton(
                        //   icon: new Icon(Icons.mode_comment_outlined, size: 14,
                        //       color: AppColors.purpleColor,),
                        //   onPressed: () {
                        //     Navigator.push(context, MaterialPageRoute(
                        //       builder: (BuildContext context) =>
                        //           NewsDetails(),),);
                        //   }
                        // ),
                      ],
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
