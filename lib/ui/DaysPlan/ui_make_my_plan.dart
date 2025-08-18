import 'package:flutter/material.dart';
// import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/Item.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_sub_category.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/ui_make_my_plan_next.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';

import '../../util/app_util.dart';
import 'sub_category_model.dart';
// import 'package:google_api_headers/google_api_headers.dart';
// import 'package:google_maps_webservice/places.dart';

class MakeMyPlan extends StatefulWidget {
  const MakeMyPlan({Key? key}) : super(key: key);

  @override
  State<MakeMyPlan> createState() => _MakeMyPlanState();
}

class _MakeMyPlanState extends State<MakeMyPlan> {
  late final List<bool> _isChecked = [];
  late List<Item> itemList;
  late List<Item> selectedList;

  final NetworkUtil _networkUtil = NetworkUtil();
  List<ClassList> categoryList = List.empty(growable: true);

  int selectedCard = -1;
  int checkedIndex = 0;

  var selectedCardValue;
  List<SubCatData>? subCateData;
  List<SubCat>? subCateList;
  late int max_count_api;
  late int category_id = 1;
  late List<int> selectedCatList = [1];
  Color cardBackgroundColor = AppColors.greyTextColorTab;
  bool isLoading = false;
  late String _deviceId = "";
  var txtStartLocation = '';
  var txtEndLocation = '';
  var startLat, startLng, endLat, endLng;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    UserPreferences.init();
    if (UserPreferences.getDeviceId() != null) {
      _deviceId = UserPreferences.getDeviceId()!;
    } else {
      _deviceId = '';
    }
    getCategoryList();
    isLoading = true;

    getSubCategoryList(selectedCatList);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        CrdSubCategory.selectedSubCatList.clear();
        Navigator.pop(context);
        return true;
      },
      child:  SafeArea(
        top: false,
        bottom: true,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Customize My Plan',
              textAlign: TextAlign.left,
              style: TextStyle(
                  color: AppColors.title_Challenge_for_kids,
                  fontFamily: 'segoe-ui',
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  letterSpacing: 0.9),
            ),
            leading: IconButton(
                icon: Icon(FontAwesomeIcons.chevronLeft,
                    color: AppColors.hometextColor, size: 18),
                onPressed: () {
                  CrdSubCategory.selectedSubCatList.clear();
                  Navigator.of(context).pop();
                }),
            centerTitle: true,
            bottom: PreferredSize(
                preferredSize: const Size.fromHeight(4.0),
                child: Container(
                  color: AppColors.btnPinkColor,
                  height: 4.0,
                )),
            backgroundColor: AppColors.btnTextColor,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 100),
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.btnPinkColor,
                                alignment: Alignment.center),
                            child: const Text(
                              'Step 1',
                              style: TextStyle(
                                letterSpacing: 0.8,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Color(0xFFFFFFFF),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.greyAccountTextColor,
                                alignment: Alignment.center),
                            child: const Text(
                              'Step 2',
                              style: TextStyle(
                                letterSpacing: 0.8,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Color(0xFFFFFFFF),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.greyAccountTextColor,
                                alignment: Alignment.center),
                            child: const Text(
                              'Step 3',
                              style: TextStyle(
                                letterSpacing: 0.8,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Color(0xFFFFFFFF),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
        
                    Text(
                      'Plan your own trip',
                      style: TextStyle(
                          fontFamily: 'segoe-ui',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.32,
                          color: AppColors.textColor),
                      textAlign: TextAlign.left,
                    ),
                    const SizedBox(
                      height: 17,
                    ),
                    Text(
                      'Select Category',
                      style: TextStyle(
                          fontFamily: 'segoe-ui',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.greyAccountTextColor1),
                      textAlign: TextAlign.left,
                    ),
                    const SizedBox(
                      height: 17,
                    ),
                    Wrap(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                          child: GridView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 1,
                              crossAxisSpacing: 1,
                              childAspectRatio: 7 / 2,
                            ),
                            itemCount: categoryList.length,
                            itemBuilder: (context, index) {
                              // print(categoryList[index].path +
                              //     categoryList[index].logo);
                              String name = categoryList[index].title;
                              //  checked = index == checkedIndex;
                              // return Card(
                              //   shape: RoundedRectangleBorder(
                              //     borderRadius: BorderRadius.circular(90),),
                              //   color: checked ? AppColors.btnPinkColor : Colors.grey.shade200,
                              //   child: FilterChip(
                              //     checkmarkColor: Colors.white,
                              //     label: Text(
                              //       categoryList[index].title,
                              //       textAlign: TextAlign.right,
                              //     ),
                              //     labelStyle: TextStyle(
                              //         fontFamily: 'segoe-ui',
                              //         fontSize: 12,
                              //         fontWeight: FontWeight.w400,
                              //         color: checked ? AppColors.btnTextColor : AppColors.textColor),
                              //     selected: checked,
                              //     onSelected: (bool value) {
                              //     //  checkedIndex = index;
                              //       print("class list array---> " +categoryList[index].title);
                              //       setState(() {
                              //       });
                              //     },
                              //     selectedColor: AppColors.btnPinkColor,
                              //   ),
                              // );
        //obly cart
                              return Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                color: selectedCatList
                                        .contains(categoryList[index].id)
                                    ? AppColors.btnPinkColor
                                    : AppColors.greyTextColorTab,
                                child: InkWell(
                                  child: Center(
                                    child: Text(
                                      categoryList[index].title,
                                      style: const TextStyle(
                                        fontFamily: 'segoe-ui',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  onTap: () {
                                    //  selectedCardValue = categoryList[index].id;
                                    print("class list array---> " +
                                        categoryList[index].title);
                                    setState(() {
                                      checkedIndex = index;
                                      category_id = categoryList[index].id;
                                      FirebaseAnalyticsGA4().setCurrentScreen(
                                          "LocationTrailsWebView",
                                          "DaysPlanNewScreen");
                                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                          'daysPlanNewSn_cell_click',
                                          'DaysPlanNewScreen',
                                          'DaysPlanNewScreen ${categoryList[index].title} cell click');
                                      if (selectedCatList
                                          .contains(categoryList[index].id)) {
                                        if (selectedCatList.length > 1) {
                                          selectedCatList
                                              .remove(categoryList[index].id);
                                          changeColor(AppColors.btnPinkColor);
                                          getSubCategoryList(selectedCatList);
                                        } else {
                                          showToast(
                                              'You have to select atleat one Category');
                                        }
                                      } else {
                                        //  if(selectedCatList.length<max_count_api) {
                                        selectedCatList
                                            .add(categoryList[index].id);
                                        changeColor(AppColors.greyTextColorTab);
                                        getSubCategoryList(selectedCatList);
                                        // }else{
                                        //   showToast('You can select max 5 categories');
                                        //
                                        // }
                                      }
                                    });
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    // const SizedBox(
                    //   height: 23,
                    // ),
                    // const Divider(
                    //   color: Color(0xFF707070),
                    //   height: 1.0,
                    //   thickness: 0.2,
                    // ),
                    // const SizedBox(
                    //   height: 10,
                    // ),
                    // isLoading
                    //     ? const Center(
                    //         child: CircularProgressIndicator(),
                    //       )
                    //     : Padding(
                    //         padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                    //         child: subCateData != null && subCateData!.isNotEmpty
                    //             ? ListView.builder(
                    //                 itemCount: subCateData!.length,
                    //                 shrinkWrap: true,
                    //                 physics: const NeverScrollableScrollPhysics(),
                    //                 itemBuilder:
                    //                     (BuildContext context, int index) {
                    //                   return CrdSubCategory(
                    //                     mai_cat: subCateData,
                    //                     id: subCateData![index].id,
                    //                     sub_cat: subCateData![index].sub_cat,
                    //                     cat_name: subCateData![index].title,
                    //                     cat_logo: subCateData![index].logo,
                    //                     cat_logo_path: subCateData![index].path,
                    //                     sub_cat_title: subCateData![index].title,
                    //                   );
                    //                 },
                    //               )
                    //             : const Center(
                    //                 child: Text("No Data Available"),
                    //               ),
                    //       ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: SizedBox(
            height: 80,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  color: AppColors.btnPinkColor,
                  height: 2.0,
                ),
                // Container(
                //   margin: EdgeInsets.only(left: 15, right: 10),
                //   child: Row(
                //     crossAxisAlignment: CrossAxisAlignment.center,
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       Flexible(
                //         child: TextButton(
                //             style: ButtonStyle(
                //                 padding: MaterialStateProperty.all<EdgeInsets>(
                //                     EdgeInsets.all(15)),
                //                 foregroundColor: MaterialStateProperty.all<Color>(
                //                     AppColors.btnPinkColor),
                //                 shape:
                //                     MaterialStateProperty.all<RoundedRectangleBorder>(
                //                         RoundedRectangleBorder(
                //                             borderRadius:
                //                                 BorderRadius.circular(18.0),
                //                             side: BorderSide(
                //                                 color: AppColors.btnPinkColor)))),
                //             onPressed: () {
                //               _handlePressedButton(1);
                //             },
                //             child: Text(
                //                 txtStartLocation != ''
                //                     ? txtStartLocation
                //                     : "Start Location",
                //                 maxLines: 2,
                //                 style: const TextStyle(fontSize: 14))),
                //       ),
                //       const SizedBox(
                //         width: 10,
                //       ),
                //       Flexible(
                //         child: TextButton(
                //             style: ButtonStyle(
                //                 padding: MaterialStateProperty.all<EdgeInsets>(
                //                     EdgeInsets.all(15)),
                //                 foregroundColor: MaterialStateProperty.all<Color>(
                //                     AppColors.btnPinkColor),
                //                 shape:
                //                     MaterialStateProperty.all<RoundedRectangleBorder>(
                //                         RoundedRectangleBorder(
                //                             borderRadius:
                //                                 BorderRadius.circular(18.0),
                //                             side: BorderSide(
                //                                 color: AppColors.btnPinkColor)))),
                //             onPressed: () {
                //               _handlePressedButton(2);
                //             },
                //             child: Text(
                //                 txtEndLocation != ''
                //                     ? txtEndLocation
                //                     : "End Location",
                //                 maxLines: 2,
                //                 style: TextStyle(fontSize: 14))),
                //       ),
                //     ],
                //   ),
                // ),
                // const SizedBox(
                //   height: 5,
                // ),
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Align(
                //       alignment: Alignment.bottomCenter,
                //       child: ElevatedButton(
                //         onPressed: () {
                //           if (CrdSubCategory.selectedSubCatList.length > 0 &&
                //               txtStartLocation != '' &&
                //               txtEndLocation != '') {
                //             FirebaseAnalyticsGA4().setCurrentScreen(
                //                 "CustomizedPlanlistScreen",
                //                 "CustomizedPlanlistScreen");
                //             FirebaseAnalyticsGA4().sendAnalyticsEvent(
                //                 'daysPlanNewSn_makemyplan_btn_click',
                //                 'DaysPlanNewScreen',
                //                 'DaysPlanNewScreen make my plan button click');
                //             Navigator.push(
                //               context,
                //               MaterialPageRoute(
                //                   builder: (context) => CustomizedPlanlist(
                //                         startLat: startLat,
                //                         startLng: startLng,
                //                         endLat: endLat,
                //                         endLng: endLng,
                //                       )),
                //             );
                //           } else if (txtStartLocation == '') {
                //             showToast('Please select start location');
                //           } else if (txtEndLocation == '') {
                //             showToast('Please select end location');
                //           } else {
                //             showToast('Please select atleast 1 place');
                //           }
                //         },
                //         style: ElevatedButton.styleFrom(
                //             primary: AppColors.btnPinkColor,
                //             alignment: Alignment.center),
                //         child: const Text(
                //           'MAKE MY PLAN',
                //           style: TextStyle(
                //             letterSpacing: 0.8,
                //             fontFamily: 'segoe-ui',
                //             fontWeight: FontWeight.w600,
                //             fontSize: 16,
                //             color: Color(0xFFFFFFFF),
                //           ),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
        
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: ElevatedButton(
                        onPressed: () {
                          // if (CrdSubCategory.selectedSubCatList.length > 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MakeMyPlanNext(
                                      subCateData: subCateData,
                                    )),
                          );
                          // } else {
                          //   showToast('Please select atleast 1 place');
                          // }
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.btnPinkColor,
                            alignment: Alignment.center),
                        child: const Text(
                          'NEXT',
                          style: TextStyle(
                            letterSpacing: 0.8,
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Color(0xFFFFFFFF),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future getCategoryList() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        print(' API Url:----> "');
        // showLoader(context);
        _networkUtil.get(Uri.parse(categories)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            ClassListCallBack ClassApiCallBack =
                ClassListCallBack.fromJson(res);
            if (ClassApiCallBack.success != null) {
              if (ClassApiCallBack.success == "success") {
                // Navigator.pop(context);
                isLoading = false;
                setState(() {
                  isLoading = true;
                  var isLoadingFuture =
                      Future.delayed(const Duration(seconds: 2), () {
                    return false;
                  });
                  isLoadingFuture.then((response) {
                    setState(() {
                      isLoading = response;
                    });
                    categoryList = ClassApiCallBack.data;
                  });
                });
              } else {
                isLoading = false;

                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              isLoading = false;

              // Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
            isLoading = false;

            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        isLoading = false;

        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      //Navigator.pop(context);
      isLoading = false;
    }
    // Fluttertoast.showToast(
    //   msg: 'No Internet',
    //   gravity: ToastGravity.CENTER,
    //   toastLength: Toast.LENGTH_SHORT,
    // );
  }

  Future getSubCategoryList(List<int> selectedCatList) async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        var string = selectedCatList.join(',');
        // print(string);
        var map = <String, dynamic>{};
        map["category_id"] = string;
        map["device_id"] = _deviceId;

        print("main_category_list ($string)");
        showLoader(context);
        _networkUtil
            .post(Uri.parse(sub_category), body: map)
            .then((dynamic res) {
          try {
            SubCatBaseModel subCatBaseModel = SubCatBaseModel.fromJson(res);
            if (subCatBaseModel.result == "success") {
              subCateData = List.empty(growable: true);
              for (int i = 0; i < subCateData!.length; i++) {
                subCateData![i].path;
              }
              setState(() {
                subCateData = subCatBaseModel.data;
                print("dataLoist${subCateData!.length}");
              });
              Navigator.pop(context);
            } else {
              Fluttertoast.showToast(
                  msg: res['result'],
                  gravity: ToastGravity.CENTER,
                  toastLength: Toast.LENGTH_SHORT);
            }
                    } catch (e) {
            Navigator.pop(context);
            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      //Navigator.pop(context);
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  void changeColor(Color changeToColor) {
    setState(() {
      cardBackgroundColor = changeToColor;
    });
  }

  // final Mode _mode = Mode.overlay;

  // Future<void> _handlePressedButton(int isSelected) async {
  //   Prediction? p = await PlacesAutocomplete.show(
  //       context: context,
  //       apiKey: googleAPKKEY,
  //       onError: onError,
  //       mode: _mode,
  //       language: 'en',
  //       strictbounds: false,
  //       types: [""],
  //       decoration: InputDecoration(
  //           hintText: 'Search',
  //           focusedBorder: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(20),
  //               borderSide: const BorderSide(color: Colors.white))),
  //       components: [Component(Component.country, "IN")]);
  //   // print(p);
  //   displayPrediction(p!, isSelected);
  // }

  // void onError(PlacesAutocompleteResponse? response) {
  //   print(response!.errorMessage);
  //   var error = response.errorMessage;
  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error!)));
  // }

  // Future<void> displayPrediction(Prediction p, int isSelected) async {
  //   GoogleMapsPlaces places = GoogleMapsPlaces(
  //       apiKey: googleAPKKEY,
  //       apiHeaders: await const GoogleApiHeaders().getHeaders());
  //   print(places.toString());
  //   var pppp = p.description;
  //   // print('G1----:${pppp}');

  //   PlacesDetailsResponse detail = await places.getDetailsByPlaceId(p.placeId!);
  //   // print(detail);
  //   var latSelected = detail.result.geometry?.location.lat;
  //   var lngSelected = detail.result.geometry?.location.lng;
  //   print('country ---$latSelected && $lngSelected ');
  //   if (isSelected == 1) {
  //     txtStartLocation = p.description!;
  //     startLat = latSelected;
  //     startLng = lngSelected;
  //   } else if (isSelected == 2) {
  //     txtEndLocation = p.description!;
  //     endLat = latSelected;
  //     endLng = lngSelected;
  //   }
  //   setState(() {});
  //   // final coordinates = new Coordinates(detail.result.geometry.location.lat,
  //   //     detail.result.geometry.location.lng);

  //   // print('country ---${setPlaceCountry}');
  // }


}

class ClassListCallBack {
  String? success;

  List<ClassList> data = List.empty(growable: true);

  ClassListCallBack(this.success, this.data);

  ClassListCallBack.fromJson(Map<String, dynamic> json) {
    success = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => ClassList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = success;
    data['data'] = this.data;
    return data;
  }
}

class ClassList {
  var id;
  var title;
  var logo;
  var path;
  var color_code;

  ClassList(
    this.id,
    this.title,
    this.logo,
    this.path,
    this.color_code,
  );

  ClassList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    color_code = json['color_code'];
    logo = json['logo'];
    path = json['path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['color_code'] = color_code;
    data['logo'] = logo;
    data['path'] = path;
    return data;
  }
}
