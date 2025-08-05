import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanModel.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_days_plan_internal.dart';
import 'package:url_launcher/url_launcher.dart';

class CrdDayPlan extends StatefulWidget {
  List<OptionArray>? optionalArray = [];

  CrdDayPlan({
    Key? key,
    this.optionalArray,
  }) : super(key: key);

  @override
  _CrdDayPlanState createState() => _CrdDayPlanState();
}

class _CrdDayPlanState extends State<CrdDayPlan> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {},
        child: SizedBox(
          height: 500,
          child:
              widget.optionalArray != null && widget.optionalArray!.isNotEmpty
                  ? ListView.builder(
                      itemCount: widget.optionalArray!.length,
                      itemBuilder: (context, index) {
                        return CrdDayPlanOptional(
                          days: widget.optionalArray![index].days,
                          visit: widget.optionalArray![index].visit,
                          title: widget.optionalArray![index].title,
                          desc: widget.optionalArray![index].description,
                          imageArray: widget.optionalArray![index].image_array,
                        );
                      },
                    )
                  : const Center(
                      child: Text("No Data Available"),
                    ),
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
