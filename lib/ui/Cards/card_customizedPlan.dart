
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/model_cusomized_plan.dart';

import 'package:kolhapur_tourism/util/app_util.dart';

class CardCustomizedPlan extends StatefulWidget {
  final String headintTitle;
  final String paraText;
  final String subText;
  final String appTitile;
  List<CustomizedMasterImageNew>? masterImagesList = [];

  CardCustomizedPlan(
      {Key? key,
      required this.headintTitle,
      required this.paraText,
      required this.subText,
      this.masterImagesList,
      required this.appTitile})
      : super(key: key);

  @override
  _CardCustomizedPlanState createState() => _CardCustomizedPlanState();
}

class _CardCustomizedPlanState extends State<CardCustomizedPlan> {
  // _updateMarker
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            widget.appTitile,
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
        body: Container(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 110,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.subText,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w800,
                          color: AppColors.bookGuideDetailBoldText,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          widget.headintTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w800,
                            color: AppColors.bookGuideDetailBoldText,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        width: 500,
                        // child : Html(
                        //   data: widget.paraText,
                        // ),
                        child: Text(
                          widget.paraText,
                          maxLines: 200,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontFamily: 'segoe-ui',
                            color: AppColors.HMDetailText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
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
              ],
            ),
          ),
        ));
  }
}
