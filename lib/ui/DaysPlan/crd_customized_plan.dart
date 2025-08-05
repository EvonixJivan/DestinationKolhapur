import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Cards/card_customizedPlan.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/model_cusomized_plan.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:url_launcher/url_launcher.dart';

class CrdCustomizedPlan extends StatefulWidget {
  final String app_title;
  final String headintTitle;
  final String btnText;
  final String paraText;
  final String subText;
  final String map_url;
  final String Visitcount;
  List<CustomizedMasterImageNew>? masterImagesList = [];
  List<DataCustomizedNew>? dataList = [];

  CrdCustomizedPlan({
    Key? key,
    required this.app_title,
    required this.headintTitle,
    required this.btnText,
    required this.paraText,
    required this.subText,
    required this.map_url,
    this.masterImagesList,
    this.dataList,
    required this.Visitcount,
  }) : super(key: key);

  @override
  _CrdCustomizedPlanState createState() => _CrdCustomizedPlanState();
}

class _CrdCustomizedPlanState extends State<CrdCustomizedPlan> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CardCustomizedPlan(
                      headintTitle: widget.headintTitle,
                      paraText: widget.paraText,
                      subText: widget.Visitcount,
                      masterImagesList: widget.masterImagesList,
                      appTitile: widget.app_title,
                    )),
          );
        },
        child: Column(
          children: [
            Container(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: RichText(
                  text: TextSpan(
                    children: <TextSpan>[
                      TextSpan(
                          text: widget.Visitcount.toString(),
                          style: const TextStyle(
                              color: Colors.black,
                              fontFamily: 'segoe-ui',
                              fontSize: 16,
                              fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
              ),
            ),
            RichText(
              text: TextSpan(
                children: <TextSpan>[
                  TextSpan(
                      text: widget.headintTitle,
                      style: const TextStyle(
                          color: Colors.black,
                          fontFamily: 'segoe-ui',
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            widget.paraText.isNotEmpty
                ? Text(
                    widget.paraText,
                    maxLines: 4,
                    style: TextStyle(
                      color: AppColors.daysPlanParaText,
                      fontFamily: 'segoe-ui',
                      fontSize: 12,
                    ),
                  )
                : Container(),
            const SizedBox(
              height: 5,
            ),
            widget.paraText.isNotEmpty
                ? Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Read more...",
                      maxLines: 2,
                      style: TextStyle(
                        color: AppColors.btnPinkColor,
                        fontFamily: 'segoe-ui',
                        fontSize: 14,
                      ),
                    ),
                  )
                : Container(),
            const SizedBox(
              height: 20,
            ),
            Column(
              children: [
                widget.masterImagesList != null &&
                        widget.masterImagesList!.isNotEmpty
                    ? CarouselSlider.builder(
                        itemCount: widget.masterImagesList!.length,
                        options: CarouselOptions(
                            autoPlay: true,
                            enlargeCenterPage: true,
                            // aspectRatio: 16/9,
                            viewportFraction: 1.5),
                        itemBuilder: (context, index, realIdx) {
                          return Stack(
                            children: [
                              Container(
                                //height: 200,
                                margin: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 0, top: 2),
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                  image: NetworkImage(
                                      "${widget.masterImagesList![index].path}/${widget.masterImagesList![index].image}"),
                                  fit: BoxFit.cover,
                                )),
                              ),
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        AppColors.btnPinkColor.withOpacity(0.7),
                                    // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12),bottomRight: Radius.circular(12))
                                  ),
                                  margin: const EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0, top: 2),
                                ),
                              )
                            ],
                          );
                        },
                      )
                    : Container(),
              ],
            ),
            const SizedBox(height: 5),
            Container(
                margin: const EdgeInsets.only(left: 0.0, right: 0.0),
                child: const Divider(
                  color: Colors.grey,
                  height: 50,
                )),
          ],
        ),
      ),
    );
  }

  _openMap() async {
    const url = 'https://www.google.com/maps/search/?api=1&query=52.32,4.917';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
