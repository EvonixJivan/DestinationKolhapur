import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/Item.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_sub_category.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/ui_customized_plan_list.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/place_type.dart';
import 'package:google_places_flutter/model/prediction.dart';

import '../../util/app_util.dart';
import 'sub_category_model.dart';

class MakeMyPlanNext extends StatefulWidget {
  List<SubCatData>? subCateData;

  // MakeMyPlanNext({Key? key}) : super(key: key);
  MakeMyPlanNext({required this.subCateData, Key? key}) : super(key: key);

  @override
  State<MakeMyPlanNext> createState() => _MakeMyPlanNState();
}

class _MakeMyPlanNState extends State<MakeMyPlanNext> {
  late final List<bool> _isChecked = [];
  late List<Item> itemList;
  late List<Item> selectedList;

  final NetworkUtil _networkUtil = NetworkUtil();
  List<ClassList> categoryList = List.empty(growable: true);

  int selectedCard = -1;
  int checkedIndex = 0;
  int isSelected = 0;
  var selectedCardValue;
  List<SubCatData>? subCateData;
  List<SubCat>? subCateList;
  late int max_count_api;
  late int category_id = 1;
  late List<int> selectedCatList = [1];
  Color cardBackgroundColor = AppColors.greyTextColorTab;
  bool isLoading = false;
  late final String _deviceId = "";
  var txtStartLocation = '';
  var txtEndLocation = '';
  var startLat, startLng, endLat, endLng;
  TextEditingController controller = TextEditingController();
  String selectedLocation = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    subCateData = widget.subCateData;
    // UserPreferences.init();
    // if (UserPreferences.getDeviceId() != null) {
    //   _deviceId = UserPreferences.getDeviceId()!;
    // } else {
    //   _deviceId = '';
    // }
    // getCategoryList();
    // isLoading = true;

    // getSubCategoryList(selectedCatList);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        CrdSubCategory.selectedSubCatList.clear();
        Navigator.pop(context);
        return true;
      },
      child: SafeArea(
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
                                backgroundColor: AppColors.greyAccountTextColor,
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
                                backgroundColor: AppColors.btnPinkColor,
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
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.only(bottom: 15),
                      child: TextButton(
                          style: ButtonStyle(
                              padding: WidgetStateProperty.all<EdgeInsets>(
                                  const EdgeInsets.all(15)),
                              foregroundColor: WidgetStateProperty.all<Color>(
                                  AppColors.btnPinkColor),
                              shape:
                                  WidgetStateProperty.all<RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(18.0),
                                          side: BorderSide(
                                              color: AppColors.btnPinkColor)))),
                          onPressed: () {
                            // _handlePressedButton(1);
                            print("G1------>");

                            isSelected = 1;

                            openPlaceDialog();
                          },
                          child: Text(
                              txtStartLocation != ''
                                  ? txtStartLocation
                                  : "Start Location",
                              maxLines: 2,
                              style: const TextStyle(fontSize: 14))),
                    ),
                    isLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : Padding(
                            padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                            child: subCateData != null &&
                                    subCateData!.isNotEmpty
                                ? ListView.builder(
                                    itemCount: subCateData!.length,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return CrdSubCategory(
                                        mai_cat: subCateData,
                                        id: subCateData![index].id,
                                        sub_cat: subCateData![index].sub_cat,
                                        cat_name: subCateData![index].title,
                                        cat_logo: subCateData![index].logo,
                                        cat_logo_path: subCateData![index].path,
                                        sub_cat_title:
                                            subCateData![index].title,
                                      );
                                    },
                                  )
                                : const Center(
                                    child: Text("No Data Available"),
                                  ),
                          ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: SizedBox(
            height: 150,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  color: AppColors.btnPinkColor,
                  height: 2.0,
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  margin: const EdgeInsets.only(left: 15, right: 10),
                  width: MediaQuery.of(context).size.width,
                  child: TextButton(
                      style: ButtonStyle(
                          padding: WidgetStateProperty.all<EdgeInsets>(
                              const EdgeInsets.all(15)),
                          foregroundColor: WidgetStateProperty.all<Color>(
                              AppColors.btnPinkColor),
                          shape:
                              WidgetStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18.0),
                                      side: BorderSide(
                                          color: AppColors.btnPinkColor)))),
                      onPressed: () {
                        // _handlePressedButton(2);
                        isSelected = 2;
                        openPlaceDialog();
                      },
                      child: Text(
                          txtEndLocation != ''
                              ? txtEndLocation
                              : "End Location",
                          maxLines: 2,
                          style: const TextStyle(fontSize: 14))),
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: ElevatedButton(
                        onPressed: () {
                          if (CrdSubCategory.selectedSubCatList.isNotEmpty &&
                              txtStartLocation != '' &&
                              txtEndLocation != '') {
                            FirebaseAnalyticsGA4().setCurrentScreen(
                                "CustomizedPlanlistScreen",
                                "CustomizedPlanlistScreen");
                            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                'daysPlanNewSn_makemyplan_btn_click',
                                'DaysPlanNewScreen',
                                'DaysPlanNewScreen make my plan button click');
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => CustomizedPlanlist(
                                        startLat: startLat,
                                        startLng: startLng,
                                        endLat: endLat,
                                        endLng: endLng,
                                      )),
                            );
                          } else if (txtStartLocation == '') {
                            showToast('Please select start location');
                          } else if (txtEndLocation == '') {
                            showToast('Please select end location');
                          } else {
                            showToast('Please select atleast 1 place');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.btnPinkColor,
                            alignment: Alignment.center),
                        child: const Text(
                          'MAKE MY PLAN',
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

  Widget placesAutoCompleteTextField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GooglePlaceAutoCompleteTextField(
        textEditingController: controller,
        googleAPIKey: googleAPKKEY,
        inputDecoration: const InputDecoration(
          hintText: "Search your location",
          border: OutlineInputBorder(),
        ),
        debounceTime: 400,
        countries: const ["in"],
        isLatLngRequired: true,
        getPlaceDetailWithLatLng: (Prediction prediction) {
          print("placeDetails: ${prediction.lat}, ${prediction.lng}");
        },
        itemClick: (Prediction prediction) {
          controller.text = prediction.description ?? "";
          controller.selection = TextSelection.fromPosition(
            TextPosition(offset: controller.text.length),
          );
          Navigator.pop(context); // ✅ Close the bottom sheet after selection
        },
        seperatedBuilder: const Divider(),
        containerHorizontalPadding: 10,
        itemBuilder: (context, index, Prediction prediction) {
          return ListTile(
            leading: const Icon(Icons.location_on),
            title: Text(prediction.description ?? ""),
          );
        },
        isCrossBtnShown: true,
      ),
    );
  }

  void changeColor(Color changeToColor) {
    setState(() {
      cardBackgroundColor = changeToColor;
    });
  }

  void openPlaceDialog() {
    controller.clear();

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.topCenter, // 👈 Show at top of screen
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.only(top: 60), // 👈 distance from top
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.all(15),
                    padding: const EdgeInsets.all(10),
                    child: const Text(
                      "Search Location",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // GooglePlaceAutoCompleteTextField(
                  //   textEditingController: controller,
                  //   googleAPIKey: googleAPKKEY,
                  //   inputDecoration: const InputDecoration(
                  //     hintText: "Type location...",
                  //     border: OutlineInputBorder(),
                  //   ),
                  //   debounceTime: 400,
                  //   countries: const ["in"],
                  //   isLatLngRequired: true,
                  //   getPlaceDetailWithLatLng: (Prediction prediction) {
                  //     print("Lat: ${prediction.lat}, Lng: ${prediction.lng}");
                  //   },
                  //   itemClick: (Prediction prediction) {
                  //     controller.text = prediction.description ?? "";
                  //     controller.selection = TextSelection.fromPosition(
                  //       TextPosition(offset: controller.text.length),
                  //     );
                  //     setState(() {
                  //       selectedLocation = prediction.description ?? "";
                  //       print('prediction ---${prediction.toString()} ');
                  //       var latSelected = prediction.lat;
                  //       var lngSelected = prediction.lng;
                  //       print('country ---$latSelected && $lngSelected ');
                  //       if (isSelected == 1) {
                  //         txtStartLocation = prediction.description!;
                  //         startLat = latSelected;
                  //         startLng = lngSelected;
                  //         print('startLat ---$startLat && $startLng ');
                  //       } else if (isSelected == 2) {
                  //         txtEndLocation = prediction.description!;
                  //         endLat = latSelected;
                  //         endLng = lngSelected;
                  //         print('endLat ---$endLat && $endLng ');
                  //       }
                  //     });
                  //     Navigator.pop(context); // ✅ Close dialog
                  //   },
                  //   seperatedBuilder: const Divider(),
                  //   itemBuilder: (context, index, Prediction prediction) {
                  //     return ListTile(
                  //       leading: const Icon(Icons.location_on),
                  //       title: Text(prediction.description ?? ""),
                  //     );
                  //   },
                  //   isCrossBtnShown: true,
                  // ),
                  GooglePlaceAutoCompleteTextField(
                    textEditingController: controller,
                    googleAPIKey: googleAPKKEY,
                    inputDecoration: const InputDecoration(
                      hintText: "Type location...",
                      border: OutlineInputBorder(),
                    ),
                    debounceTime: 400,
                    countries: const ["in"],
                    isLatLngRequired: true, // 👈 ensures lat/lng is fetched
                    getPlaceDetailWithLatLng: (Prediction prediction) {
                      // ✅ This is where you get lat/lng
                      print("Lat: ${prediction.lat}, Lng: ${prediction.lng}");

                      setState(() {
                        selectedLocation = prediction.description ?? "";
                        if (isSelected == 1) {
                          txtStartLocation = prediction.description!;
                          startLat = double.parse(prediction.lat!);
                          startLng = double.parse(prediction.lng!);
                        } else if (isSelected == 2) {
                          txtEndLocation = prediction.description!;
                          endLat = double.parse(prediction.lat!);
                          endLng = double.parse(prediction.lng!);
                        }
                      });

                      Navigator.pop(context); // ✅ Close dialog after selection
                    },
                    itemClick: (Prediction prediction) {
                      // ✅ Only update text here, don't rely on lat/lng
                      controller.text = prediction.description ?? "";
                      controller.selection = TextSelection.fromPosition(
                        TextPosition(offset: controller.text.length),
                      );
                    },
                    seperatedBuilder: const Divider(),
                    itemBuilder: (context, index, Prediction prediction) {
                      return ListTile(
                        leading: const Icon(Icons.location_on),
                        title: Text(prediction.description ?? ""),
                      );
                    },
                    isCrossBtnShown: true,
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(0, -1), // 👈 Start from top outside screen
            end: Offset.zero,
          ).animate(anim1),
          child: child,
        );
      },
    );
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
