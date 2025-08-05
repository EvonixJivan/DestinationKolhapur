
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/max_count_model.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/sub_category_model.dart';

import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

class CrdSubCategory extends StatefulWidget {
  late final String cat_logo_path;
  late final String cat_logo;
  late final String cat_name;
  late final String sub_cat_title;
  final int id;
  List<SubCat>? sub_cat = [];
  List<SubCatData>? mai_cat = [];
  static List selectedSubCatList = [];
  Map<String, String> catHashMap = {};

  CrdSubCategory({
    Key? key,
    required this.cat_logo_path,
    required this.cat_logo,
    required this.cat_name,
    required this.sub_cat_title,
    this.sub_cat,
    this.mai_cat,
    required this.id,
  }) : super(key: key);

  @override
  _CrdSubCategoryState createState() => _CrdSubCategoryState();
}

class _CrdSubCategoryState extends State<CrdSubCategory> {
  final NetworkUtil _networkUtil = NetworkUtil();
  late int max_count_api;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    isLoading = true;
    getMaxCout();
  }

  @override
  Widget build(BuildContext context) {
    bool selectedDam = false;
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5, top: 5),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Container(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Image.network(
                            '${widget.cat_logo_path}/${widget.cat_logo}',
                            height: 18,
                            width: 19,
                            color: Colors.black),
                        const SizedBox(
                          width: 5,
                        ),
                        Text(
                          widget.sub_cat_title,
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.greyAccountTextColor1),
                          textAlign: TextAlign.left,
                        )
                      ],
                    ),
                    const SizedBox(
                      width: 18,
                    ),
                    Container(
                      child: ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget.sub_cat!.length,
                          itemBuilder: (context, index) {
                            int position = widget.sub_cat![index].id;
                            return Theme(
                              data: ThemeData(
                                  unselectedWidgetColor: AppColors.blue_circle),
                              child: CheckboxListTile(
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                value: CrdSubCategory.selectedSubCatList
                                    .contains(widget.sub_cat![index].id),
                                onChanged: (bool? selected) {
                                  _onCategorySelected(
                                      selected!, widget.sub_cat![index].id);
                                },
                                title: Text(
                                  widget.sub_cat![index].title,
                                  style: TextStyle(
                                      color: AppColors.btnPinkColor,
                                      fontSize: 16,
                                      fontFamily: 'Century Gothic'),
                                ),
                              ),
                            );
                          }),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onCategorySelected(bool selected, aoiId) {
    if (selected == true) {
      setState(() {
        print('GoesOnceIf');
        print(CrdSubCategory.selectedSubCatList.toString());
        if (CrdSubCategory.selectedSubCatList.length < max_count_api) {
          CrdSubCategory.selectedSubCatList.add(aoiId);
        } else {
          showToast('You can select max $max_count_api Places');
        }
        // widget.catHashMap.addEntries([MapEntry(widget.id.toString(),aoiId.toString())]);
        // for (int i = 0; i < widget.sub_cat!.length; i++) {
        //
        //   widget.catHashMap.addEntries([MapEntry(widget.id.toString(),widget.sub_cat![i].id.toString())]);
        //
        //   print("object : " + widget.catHashMap.toString());
        // }
        //  print(widget.catHashMap);
      });
    } else {
      setState(() {
        print('GoesOnceElse');
        if (CrdSubCategory.selectedSubCatList.length > 1) {
          CrdSubCategory.selectedSubCatList.remove(aoiId);
        } else {
          showToast('You have to select atleast one place');
        }

        // widget.catHashMap.remove([MapEntry(widget.id.toString(),aoiId.toString())]);
        // print(widget.catHashMap);
        // //
        // // for (int i = 0; i < widget.sub_cat!.length; i++) {
        // //
        // //   widget.catHashMap.remove([MapEntry(widget.id.toString(),widget.sub_cat![i].id.toString())]);
        // //
        // //   print("object : " + widget.catHashMap.toString());
        // // }
      });
    }

    // print(widget.catHashMap);
    // CrdSubCategory.selectedSubCatList.add(widget.catHashMap);
    print("SelectedFinal${CrdSubCategory.selectedSubCatList}");

    var string = CrdSubCategory.selectedSubCatList.join(',');

    print(string);
  }

  Future getMaxCout() async {
    isLoading = true;
    bool isOnline = await hasInternetConnection();
    if (isOnline) {

      try {
        _networkUtil.get(Uri.parse(max_count)).then((dynamic res) {
          try {
            MaxCountModel maxCountModel = MaxCountModel.fromJson(res);
            if (maxCountModel.result == "success") {
              isLoading = false;
              setState(() {
                isLoading = true;
                var isLoadingFuture =
                    Future.delayed(const Duration(seconds: 1), () {
                  return false;
                });
                isLoadingFuture.then((response) {
                  setState(() {
                    isLoading = response;
                  });

                  max_count_api = maxCountModel.maxcount;
                  print("max_count$max_count_api");
                });
              });
            } else {
              isLoading = false;
              Fluttertoast.showToast(
                  msg: res['result'],
                  gravity: ToastGravity.CENTER,
                  toastLength: Toast.LENGTH_SHORT);
            }
                    } catch (e) {
            isLoading = false;

            Navigator.pop(context);
            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        isLoading = false;

        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }
}
