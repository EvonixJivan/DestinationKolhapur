import 'package:carousel_slider/carousel_slider.dart' as cs;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/Cards/card_Historical_moments.dart';
import 'package:kolhapur_tourism/ui/TopPlaces/HistoricalClassModel.dart';
import 'package:kolhapur_tourism/ui/food_experience/ui_gourmet_food.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/model_historical_list_call_back.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';

class FoodExperiences extends StatefulWidget {
  FoodExperiences(
      {required this.title, required this.category_id, Key? key})
      : super(key: key);
  String title;
  int category_id;

  @override
  _FoodExperiencesState createState() => _FoodExperiencesState();
}

class _FoodExperiencesState extends State<FoodExperiences> {
  List<DataNew>? dataList;
  final List<String> imageSliders = List.empty(growable: true);
  List<MasterImageNew>? masterImagesList;
  late cs.CarouselSlider carouselSlider;
  late CarouselController carouselController;
  final NetworkUtil _networkUtil = NetworkUtil();
  HistoricalClassModel? dashboardDetailsCallBack;
  late String _deviceId = "";

  @override
  void initState() {
    super.initState();

    UserPreferences.init();
    _deviceId = UserPreferences.getDeviceId()!;

    getList();
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Food Experiences',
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
        body: Stack(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.shoppingCart,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Experience the Real",
                                    style: TextStyle(
                                      color: AppColors.shoppingCartText,
                                      fontFamily: 'segoe',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "Home Made organic",
                                    style: TextStyle(
                                      color: AppColors.shoppingCartText,
                                      fontFamily: 'segoe',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "taste",
                                    style: TextStyle(
                                      color: AppColors.shoppingCartText,
                                      fontFamily: 'segoe',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Container(
                                    // margin: EdgeInsets.fromLTRB(10, 10, 10, bottom),
                                    child: TextButton(
                                      style: TextButton.styleFrom(
                                          backgroundColor: AppColors.btnPinkColor,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 45),
                                          shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                  color: AppColors.btnPinkColor),
                                              borderRadius:
                                                  BorderRadius.circular(5.0))),
                                      onPressed: () {
                                        FirebaseAnalyticsGA4().setCurrentScreen(
                                            "GourmetFoodScreen",
                                            "FoodExperiencesScreen");
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (BuildContext context) =>
                                                const GourmetFood(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'GOURMET FOOD',
                                        style: TextStyle(
                                            fontFamily: 'seguisb',
                                            fontWeight: FontWeight.w600,
                                            fontSize: 11,
                                            color: AppColors.btnTextColor),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Container(
                                child: Image.asset(
                                  AppAssetsConstants.KTLogo,
                                  width: SizeConfig.widthMultiplier * 15,
                                  height: (SizeConfig.heightMultiplier * 15),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                    child: dataList != null && dataList!.isNotEmpty
                        ? ListView.builder(
                            itemCount: dataList!.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {},
                                child: CardHistoricalMoments(
                                  app_title: widget.title,
                                  headintTitle: dataList![index].title,
                                  btnText: "Direction",
                                  paraText: dataList![index].description,
                                  subText: 'Historical Monuments',
                                  map_url: dataList![index].map_url,
                                  apple_url: dataList![index].apple_url,
                                  masterImagesList: masterImagesList,
                                  dataList: dataList,
                                  imageList: imageSliders,
                                  category_id: widget.category_id.toString(),
                                  imagePhoneIcon: AppAssetsConstants.PhoneIcon,
                                  cat_logo: '',
                                ),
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
          ],
        ),
      ),
    );
  }

  Future getList() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        await UserPreferences.init();
        var map = <String, dynamic>{};
        map["category_id"] = widget.category_id.toString();
        map["device_id"] = _deviceId;
        print("main_category_list ($map)");
        showLoader(context);

        _networkUtil
            .post(Uri.parse(main_master), body: map)
            .then((dynamic res) {
          try {
            // HistoricalListCallBack historicalListCallBack =
            // HistoricalListCallBack.fromJson(res);
            HistoricalListCallNewBack historicalListCallNewBack =
                HistoricalListCallNewBack.fromJson(res);

            if (historicalListCallNewBack.result == "success") {
              dataList = List.empty(growable: true);
              masterImagesList = List.empty(growable: true);
              setState(() {
                dataList = historicalListCallNewBack.data;
                masterImagesList = dataList![0].master_images;
                for (int i = 0; i < masterImagesList!.length; i++) {
                  String path = '${masterImagesList![i].path}/${masterImagesList![i].image}';
                  imageSliders.add(path);
                }
                print(dataList.toString());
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
}

class HistoricalListCallBack {
  String? success;
  List<HistoricalList> data = List.empty(growable: true);

  HistoricalListCallBack(this.success, this.data);

  HistoricalListCallBack.fromJson(Map<String, dynamic> json) {
    success = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => HistoricalList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = success;
    data['data'] = this.data;
    return data;
  }
}

class HistoricalList {
  var description;
  var title;
  var map_url;
  var apple_url;
  List<ImagesModel> master_images = List.empty(growable: true);

  HistoricalList(
    this.description,
    this.title,
    this.map_url,
    this.apple_url,
    this.master_images,
  );

  HistoricalList.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    title = json['title'];
    map_url = json['map_url'];
    apple_url = json['apple_url'];
    var masterImages = json['master_images'] as List;
    masterImages = masterImages.map((e) => ImagesModel.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['description'] = description;
    data['title'] = title;
    data['map_url'] = map_url;
    data['apple_url'] = apple_url;
    data['master_images'] = master_images;
    return data;
  }
}

class ImagesModel {
  var image;
  var path;

  ImagesModel(
    this.image,
    this.path,
  );

  ImagesModel.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    path = json['path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['path'] = path;
    return data;
  }
}
