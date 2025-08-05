import 'dart:core';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanModel.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:url_launcher/url_launcher.dart';

class CrdDayPlanOptional extends StatefulWidget {
  List<OptionArray>? optionalArray = [];
  String visit;
  String title;
  String desc;
  String days;
  List<DaysPlanImageModel>? imageArray;

  CrdDayPlanOptional({
    Key? key,
    this.optionalArray,
    required this.visit,
    required this.title,
    required this.desc,
    required this.days,
    this.imageArray,
  }) : super(key: key);
  List<String>? daysNameArray;
  @override
  _CrdDayPlanOptionalState createState() => _CrdDayPlanOptionalState();
}

class _CrdDayPlanOptionalState extends State<CrdDayPlanOptional> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {},
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: SizeConfig.widthMultiplier * 87,
                  color: AppColors.btnPinkColor,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      widget.days,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: "segoe-ui",
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Text(
                  widget.visit,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontFamily: "segoe-ui",
                    fontSize: 16,
                    color: AppColors.listTextHeadingColor,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    color: AppColors.daysPlanParaText,
                    fontFamily: 'segoe-ui',
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              widget.desc,
              style: TextStyle(
                color: AppColors.daysPlanParaText,
                fontFamily: 'segoe-ui',
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            widget.imageArray!.isNotEmpty
                ? CarouselSlider.builder(
                    itemCount: widget.imageArray!.length,
                    options: CarouselOptions(
                        autoPlay: true,
                        // aspectRatio: 16/9,
                        viewportFraction: 1),
                    itemBuilder: (context, index, realIdx) {
                      return Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          image: DecorationImage(
                            image: NetworkImage('${widget.imageArray![index].path}/${widget.imageArray![index].image}'),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      );
                    },
                  )
                : Container(),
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
