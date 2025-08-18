import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
// import 'package:downloads_path_provider_28/downloads_path_provider_28.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanModel.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/LocationTrailModel.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_days_plan.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/days_model_list.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/ui_web_location_trail.dart';
import 'package:kolhapur_tourism/ui/Location_Trail/ui_web_view_customize_trail_iOS.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/card_WaysToTravel.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:location/location.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:permission_handler/permission_handler.dart';

class DaysPlanNew extends StatefulWidget {
  const DaysPlanNew({Key? key}) : super(key: key);

  @override
  _DaysPlanNewState createState() => _DaysPlanNewState();
}

class _DaysPlanNewState extends State<DaysPlanNew> {
  String download_pdf = '';
  Dio dio = Dio();
  String progress = '';
  late DaysPlanModel day_plan_model;
  final NetworkUtil _networkUtil = NetworkUtil();
  List<DaysList>? daysList;
  List<DataDaysPlan>? dataDaysPlan;
  List<DataDaysPlan>? dataDaysPlanForOption;
  List<String>? optionArray = ['Select'];
  var dropdownValuelanguage;
  var dropDownOptionValue;
  int first = 0;
  late String defaultDayStr = '';
  String defaultDayInt = '';
  late String defaultOptionalInt = '';
  late Data _data;
  late LocationData _location;
  late String _error;
  Location location = Location();
  var body;
  // String googleUrl = 'https://democheck.in/kolhapur_tourism/map-route.php?';
  String googleUrl = '${base_url_main}map-route.php?';

  late String _deviceId = "";

  @override
  void initState() {
    // Map<String, dynamic> userSession =
    //     json.decode(UserPreferences.getUserModelData()!);
    // print('Map = $userSession');
    // print("UserID" + UserPreferences.getUserId().toString());
    // super.initState();
    print("user device id ==> ${UserPreferences.getDeviceId()}");
    if (UserPreferences.getDeviceId() != null) {
      print("user device id ==> ${UserPreferences.getDeviceId()}");
      _deviceId = UserPreferences.getDeviceId()!;
    } else {
      _deviceId = '';
    }
    _getLocation();
  }

  Future<void> getStoragePermission() async {
    if (await Permission.storage.request().isGranted) {
      startDownloading();
      setState(() {});
    } else if (await Permission.storage.request().isPermanentlyDenied) {
      showToast("Please allow storage permission");
      await openAppSettings();
    } else if (await Permission.storage.request().isDenied) {
      showToast("Please allow storage permission");
      setState(() {});
    }
  }

  Future<void> _getLocation() async {
    setState(() {
      _error = '';
    });
    try {
      final LocationData locationResult = await location.getLocation();
      setState(() {
        _location = locationResult;
        print("locattion${_location.latitude}  ${_location.longitude}");
        getDayPlans();
      });
    } on PlatformException catch (err) {
      setState(() {
        _error = err.code;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Days Plan',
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
            backgroundColor: AppColors.appBarColor,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 5, 0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Select Days Of Travel',
                            style: TextStyle(
                                fontFamily: 'segoe-ui',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.greyAccountTextColor1),
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                child: Container(
                                  margin: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier * 2,
                                  ),
                                  height: 55,
                                  width: 55,
                                  child: FormField<String>(
                                    builder: (FormFieldState<String> state) {
                                      return InputDecorator(
                                        decoration: InputDecoration(
                                          border: const UnderlineInputBorder(),
                                          hintStyle: TextStyle(
                                              color: AppColors.btnPinkColor),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                              hint: Text(defaultDayStr.toString(),
                                                  style: TextStyle(
                                                      color: AppColors.textColor,
                                                      fontSize: 14)),
                                              dropdownColor:
                                                  AppColors.appBarColor,
                                              iconEnabledColor:
                                                  AppColors.btnPinkColor,
                                              value: dropdownValuelanguage,
                                              isDense: true,
                                              onChanged: (newValue) {
                                                setState(() {
                                                  dropdownValuelanguage =
                                                      newValue;
                                                  print(
                                                      "Selected language Id is ======> ($dropdownValuelanguage)");
                                                  //  dataDaysPlan!.clear();
                                                  dropDownOptionValue = null;
                                                  defaultDayInt =
                                                      dropdownValuelanguage
                                                          .toString();
                                                  dataDaysPlanForOption?.clear();
                                                  dataDaysPlan?.clear();
                                                  getDataUnderDays(defaultDayInt);
                                                });
                                              },
                                              items: daysList != null
                                                  ? daysList!.map((model) {
                                                      return DropdownMenuItem(
                                                        value:
                                                            model.id.toString(),
                                                        child: Text(
                                                          model.name.toString(),
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              color:
                                                                  Colors.black),
                                                        ),
                                                      );
                                                    }).toList()
                                                  : optionArray!.map((model) {
                                                      return DropdownMenuItem(
                                                        value: defaultDayStr
                                                            .toString(),
                                                        child: Text(
                                                          defaultDayStr
                                                              .toString(),
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              color:
                                                                  Colors.black),
                                                        ),
                                                      );
                                                    }).toList()),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            const VerticalDivider(width: 1.0),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                child: Container(
                                  margin: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier * 2,
                                  ),
                                  height: 55,
                                  width: 55,
                                  child: FormField<String>(
                                    builder: (FormFieldState<String> state) {
                                      return InputDecorator(
                                        decoration: InputDecoration(
                                          border: const UnderlineInputBorder(),
                                          hintStyle: TextStyle(
                                              color: AppColors.btnPinkColor),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                              hint: Text(defaultOptionalInt,
                                                  style: TextStyle(
                                                      color: AppColors.textColor,
                                                      fontSize: 14)),
                                              dropdownColor:
                                                  AppColors.appBarColor,
                                              iconEnabledColor:
                                                  AppColors.btnPinkColor,
                                              value: dropDownOptionValue,
                                              isDense: true,
                                              onChanged: (newValue) {
                                                setState(() {
                                                  dropDownOptionValue = null;
                                                  dropDownOptionValue = newValue;
                                                  defaultOptionalInt =
                                                      dropDownOptionValue;
                                                  getDataUnderOptions(
                                                      defaultOptionalInt);
                                                  List<DataDaysPlan>?
                                                      dataDaysPlanSortedList;
                                                  // for (int i = 0; i < dataDaysPlan!.length; i++) {
                                                  //   print('DaysPlanListModel' + dropdownValuelanguage.toString());
                                                  //
                                                  //   if (dataDaysPlan![i].days_id==dropDownOptions) {
                                                  //     dataDaysPlanSortedList!.add(dataDaysPlan![i]);
                                                  //     print('DaysPlanListModel' + dataDaysPlanSortedList.toString());
                                                  //   }
                                                  // }
                                                  print(
                                                      "Selected language Id is ======> ($dropdownValuelanguage)");
                                                });
                                              },
                                              items: dataDaysPlanForOption != null
                                                  ? dataDaysPlanForOption!
                                                      .map((model) {
                                                      return DropdownMenuItem(
                                                        value: model.options
                                                            .toString(),
                                                        child: Text(
                                                          model.options
                                                              .toString(),
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              color:
                                                                  Colors.black),
                                                        ),
                                                      );
                                                    }).toList()
                                                  : optionArray!.map((model) {
                                                      return DropdownMenuItem(
                                                        value: defaultOptionalInt,
                                                        child: Text(
                                                          defaultOptionalInt,
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              color:
                                                                  Colors.black),
                                                        ),
                                                      );
                                                    }).toList()),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 30.0),
                        child: Row(
                          children: [
                            const Expanded(child: Text('')),
                            Container(
                              height: 30,
                              width: 130,
                              //margin: EdgeInsets.fromLTRB(40, 0, 0, 0),
                              color: AppColors.daysPlanLocationBgColor,
                              child: Row(
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(6, 0, 0, 0),
                                    child: Icon(
                                      Icons.my_location,
                                      size: 18,
                                      color: AppColors.btnPinkColor,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      print(body);
                                      if (Platform.isAndroid) {
                                        FirebaseAnalyticsGA4().setCurrentScreen(
                                            "LocationTrailsWebView",
                                            "DaysPlanNewScreen");
                                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                            'daysPlanNewSn_locationtrail_btn_click',
                                            'DaysPlanNewScreen',
                                            'DaysPlanNewScreen location trail button click');
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  LocationTrailsWebView(
                                                      title: '',
                                                      url:
                                                          '${googleUrl}lat=${_location.latitude}&long=${_location.longitude}&station=$body')),
                                        );
                                                                          } else {
                                        FirebaseAnalyticsGA4().setCurrentScreen(
                                            "CustomizeTrailWebViewIOS",
                                            "SDaysPlanNewScreen");
                                        FirebaseAnalyticsGA4().setCurrentScreen(
                                            "LocationTrailsWebView",
                                            "DaysPlanNewScreen");
                                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                            'daysPlanNewSn_locationtrail_btn_click',
                                            'DaysPlanNewScreen',
                                            'DaysPlanNewScreen location trail button click');
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  CustomizeTrailWebViewIOS(
                                                      title: '',
                                                      url:
                                                          '${googleUrl}lat=${_location.latitude}&long=${_location.longitude}&station=$body')),
                                        );
                                      }
                                    },
                                    child: Text(
                                      'Location Trail',
                                      style: TextStyle(
                                          color: AppColors.listTextHeadingColor,
                                          fontFamily: 'segoe-ui',
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 500,
                        child: dataDaysPlan != null && dataDaysPlan!.isNotEmpty
                            ? ListView.builder(
                                itemCount: dataDaysPlan!.length,
                                itemBuilder: (context, index) {
                                  return CrdDayPlan(
                                      optionalArray:
                                          dataDaysPlan![index].option_array);
                                },
                              )
                            : const Center(
                                child: Text(""),
                              ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: AppColors.btnPinkColor,
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Image.asset(
                AppAssetsConstants.pdf_download,
              ),
            ),
            onPressed: () async {
              download_pdf = day_plan_model.download_pdf;
      
              print(download_pdf);
              FirebaseAnalyticsGA4()
                  .setCurrentScreen("LocationTrailsWebView", "DaysPlanNewScreen");
              FirebaseAnalyticsGA4().sendAnalyticsEvent(
                  'daysPlanNewSn_pdf_icon_click',
                  'DaysPlanNewScreen',
                  'DaysPlanNewScreen pdf icon click');
              if (Platform.isIOS) {
                getStoragePermission();
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PDFScreen(path: download_pdf),
                  ),
                );
              }
              //
              // _download("abc",
              //     "https://democheck.in/kolhapur_tourism/20220524135948.pdf");
            },
          )),
    );
  }

  void startDownloading() async {
    // const String url = download_pdf;

    DateTime now = DateTime.now();
    String formattedDate = DateFormat('kkmmssyyddMM').format(now);
    var formatterTime = DateFormat('kk:mm');
    String fileName = "kolhapur Destination$formattedDate.pdf";

    fileName.toString().replaceAll(" ", "");
    fileName.toString().replaceAll(":", "");
    String path = await _getFilePath(fileName);

    await dio.download(
      download_pdf,
      path,
      onReceiveProgress: (recivedBytes, totalBytes) {
        setState(() {
          // progress = (recivedBytes / totalBytes) * 100;
          progress = "${(recivedBytes / totalBytes * 100).toStringAsFixed(0)}%";
        });
        if (Platform.isIOS) {
          showToast(progress.toString());
        }
      },
      deleteOnError: true,
    ).then((_) {
//      showToast(progress.toString());
      OpenFile.open(path);
      // Navigator.pop(context);
    });
  }

  Future<String> _getFilePath(String filename) async {
    final dir = await _getDownloadDirectory();
    final savePath = path.join(dir!.path, filename);
    return "${dir.path}/$filename";
  }

  Future<Directory?> _getDownloadDirectory() async {
    if (Platform.isAndroid) {
    // On Android, getDownloadsDirectory() might return null if unavailable
    final dir = await getDownloadsDirectory();
    if (dir == null) {
      // fallback to external storage
      return await getExternalStorageDirectory();
    }
    return dir;
  } else {
    // On iOS/Mac/Linux, use application documents directory
    return await getApplicationDocumentsDirectory();
  }
  }

  Future getDayPlans() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        print(days_list);
        showLoader(context);
        _networkUtil.get(Uri.parse(days_list)).then((dynamic res) {
          try {
            print(res);
            DaysModelList dayPlanModel = DaysModelList.fromJson(res);
            if (dayPlanModel.result == "success") {
              daysList = List.empty(growable: true);
              setState(() {
                daysList = dayPlanModel.data;
                print('DaysPlan$daysList');
                defaultDayStr = daysList![0].name;
                defaultDayInt = daysList![0].id.toString();
              });
              getDataUnderDays(defaultDayInt.toString());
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

  Future getDataUnderOptions(String defaultOptionalInt) async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        var map = <String, dynamic>{};

        map["day_id"] = defaultDayInt.toString();
        map["option_name"] = defaultOptionalInt;
        map["latitude"] = _location.latitude.toString();
        map["longitude"] = _location.longitude.toString();
        map["device_id"] = _deviceId;
        print('DaysPlanModel $map');
        showLoader(context);
        _networkUtil.post(Uri.parse(days_plan), body: map).then((dynamic res) {
          try {
            print(res);
            day_plan_model = DaysPlanModel.fromJson(res, days_plan);
            if (day_plan_model.result == "success") {
              dataDaysPlan = List.empty(growable: true);
              setState(() {
                dataDaysPlan = day_plan_model.data;
                // for (var i = 0; i < dataDaysPlan!.length; i++) {
                //   for (var j = 0; j < dataDaysPlan![i].option_array!.length; j++) {
                //     if(dataDaysPlan![i].option_array![j].days.contains("Day 1")) {
                //       dataDaysPlan![i].option_array![0].daysStatus = true;
                //       dataDaysPlan![i].option_array![j].daysStatus = false;
                //       print('DaysStatus'+dataDaysPlan![i].option_array![j].daysStatus.toString());
                //     }else{
                //
                //     }
                //   }
                // }
                print('dropDownDays === $dropdownValuelanguage');
                locationtrailsdataparse();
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
            AppLog.showLog("ErrorCatch$e");
            dropDownOptionValue = '';
          }
        });
      } catch (ex) {
        AppLog.showLog("ErrorMatch $ex");
        Navigator.pop(context);
        dropDownOptionValue = '';
      }
    } else {
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  Future getDataUnderDays(String defaultDayInt) async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        var map = <String, dynamic>{};
        map["day_id"] = defaultDayInt;
        map["device_id"] = _deviceId;
        map["latitude"] = _location.latitude.toString();
        map["longitude"] = _location.longitude.toString();
        // if(dropDownOptionValue){
        //   map["option_name"] = dropDownOptionValue.toString();
        // }
        print('DaysPlanModel $map');
        showLoader(context);
        _networkUtil.post(Uri.parse(days_plan), body: map).then((dynamic res) {
          try {
            print(res);
            DaysPlanModel dayPlanModel =
                DaysPlanModel.fromJson(res, days_plan);
            if (dayPlanModel.result == "success") {
              //  dataDaysPlan = List.empty(growable: true);
              setState(() {
                dataDaysPlan = dayPlanModel.data;
                print('dropDownDays === $dropdownValuelanguage');
                dataDaysPlanForOption = dayPlanModel.data;
                defaultOptionalInt = dataDaysPlanForOption![0].options;
                locationtrailsdataparse();
              });
              getDataUnderOptions(defaultOptionalInt);
              Navigator.pop(context);
            } else {
              Fluttertoast.showToast(
                  msg: res['result'],
                  gravity: ToastGravity.CENTER,
                  toastLength: Toast.LENGTH_SHORT);
            }
                    } catch (e) {
            Navigator.pop(context);
            AppLog.showLog("ErrorCatch$e");
            dropDownOptionValue = '';
          }
        });
      } catch (ex) {
        AppLog.showLog("ErrorMatch $ex");
        Navigator.pop(context);
        dropDownOptionValue = '';
      }
    } else {
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  locationtrailsdataparse() {
    List<LocationTrailModel> selectedorders = [];
    for (var i = 0; i < dataDaysPlan!.length; i++) {
      for (var j = 0; j < dataDaysPlan![i].option_array!.length; j++) {
        selectedorders.add(LocationTrailModel(
          lat: dataDaysPlan![i].option_array![j].latitude,
          lng: dataDaysPlan![i].option_array![j].longitude,
        ));
      }
    }
    List jsonList = [];
    selectedorders.map((item) => jsonList.add(item.toJson())).toList();
    print(jsonList);
    //Map data = jsonList;
    //   print(data);
    body = json.encode(jsonList);
    print(body);
  }
}
