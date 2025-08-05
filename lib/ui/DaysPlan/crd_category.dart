import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/sub_category_model.dart';

import 'package:kolhapur_tourism/util/app_util.dart';

class CrdCategory extends StatelessWidget {
  final String title;
  List<SubCat>? dataList = [];
  CrdCategory({
    Key? key,
    required this.title,
    List<SubCat>? data_list,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool selectedDam = false;
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5, top: 5),
      child: Center(
        child: InkWell(
          onTap: () {},
          child: Column(
            children: [
              Container(
                child: Column(
                  children: [
                    CheckboxListTile(
                      title: Text(title,
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.shoppingCartText,
                              letterSpacing: 0.28),
                          textAlign: TextAlign.left),
                      selected: false,
                      autofocus: false,
                      tristate: false,
                      activeColor: const Color(0xFFFFFFFF),
                      checkColor: const Color(0xFFB83058),
                      contentPadding: const EdgeInsets.all(0),
                      side: WidgetStateBorderSide.resolveWith(
                        (states) =>
                            const BorderSide(width: 1.0, color: Color(0xFFB83058)),
                      ),
                      onChanged: (bool? value) {},
                      controlAffinity: ListTileControlAffinity.leading,
                      value: true, //  <-- leading Checkbox
                    ),
                    // Row(
                    //   children: [
                    //     Image.asset(AppAssetsConstants.dams,
                    //         height: 18, width: 19, color: Colors.black),
                    //     SizedBox(
                    //       width: 5,
                    //     ),
                    //     Text(
                    //       sub_cat_title,
                    //       style: TextStyle(
                    //           fontFamily: 'segoe-ui',
                    //           fontSize: 14,
                    //           fontWeight: FontWeight.w600,
                    //           color: AppColors.greyAccountTextColor1),
                    //       textAlign: TextAlign.left,
                    //     )
                    //   ],
                    // ),
                    // SizedBox(
                    //   width: 18,
                    // ),
                    // Padding(
                    //   padding: EdgeInsets.fromLTRB(15, 15, 15, 0),
                    //   child: dataList != null && dataList!.length > 0
                    //       ? ListView.builder(
                    //     itemCount: dataList!.length,
                    //     itemBuilder: (context, index) {
                    //       return CheckboxListTile(
                    //         title: Text("sub_cat_title",
                    //             style: TextStyle(
                    //                 fontFamily: 'segoe-ui',
                    //                 fontSize: 14,
                    //                 fontWeight: FontWeight.w400,
                    //                 color: AppColors.shoppingCartText,
                    //                 letterSpacing: 0.28),
                    //             textAlign: TextAlign.left),
                    //         selected: false,
                    //         autofocus: false,
                    //         tristate: false,
                    //         activeColor: Color(0xFFFFFFFF),
                    //         checkColor: Color(0xFFB83058),
                    //         contentPadding: EdgeInsets.all(0),
                    //         side: MaterialStateBorderSide.resolveWith(
                    //               (states) =>
                    //               BorderSide(
                    //                   width: 1.0, color: Color(0xFFB83058)),
                    //         ),
                    //         onChanged: (bool? value) {},
                    //         controlAffinity: ListTileControlAffinity.leading,
                    //         value: true, //  <-- leading Checkbox
                    //       );
                    //     },
                    //   )
                    //       : Center(
                    //     child: Text("No Data Available"),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
