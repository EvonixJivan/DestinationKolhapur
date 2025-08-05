import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:kolhapur_tourism/ui/Cards/card_Historical_moments.dart';
import 'package:kolhapur_tourism/ui/Dashboard/dashboard.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/LocationTrailModel.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_customized_plan.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_days_plan.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/crd_sub_category.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/model_cusomized_plan.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/pdf_api.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/ui_web_location_trail.dart';
import 'package:kolhapur_tourism/ui/Location_Trail/ui_web_view_customize_trail_iOS.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/model_historical_list_call_back.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/ui_historical_moments.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/card_WaysToTravel.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:location/location.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as path;
// import 'package:downloads_path_provider_28/downloads_path_provider_28.dart';
import 'package:permission_handler/permission_handler.dart';

class CustomizedPlanlist extends StatefulWidget {
  final double startLat, startLng, endLat, endLng;
  const CustomizedPlanlist(
      {required this.startLat,
      required this.startLng,
      required this.endLat,
      required this.endLng,
      Key? key})
      : super(key: key);

  @override
  _CustomizedPlanlistState createState() => _CustomizedPlanlistState();
}

class _CustomizedPlanlistState extends State<CustomizedPlanlist> {
  final NetworkUtil _networkUtil = NetworkUtil();
  List<DataCustomizedNew>? dataList;
  List<CustomizedMasterImageNew>? masterImagesList;
  List<String> countArray = [];
  int count = 0;
  final int _progress = 0;
  late LatLng currentPostion;
  late String desiredAccuracy;
  var body1;
  bool isLoading = false;
  String totalDist = '';
  String totalTime = '';
  String totalPlaces = '';
  String download_pdf = '';
  late GoogleMapController mapController;
  late Marker marker;
  Location location = Location();
  late LocationData _location;
  late String _error;
  // String googleUrl = 'https://democheck.in/kolhapur_tourism/map-route.php?';
  String googleUrl = '${base_url_main}map-route.php?';

  final Dio _dio = Dio();
  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;
  final String _fileUrl = "";
  final ReceivePort _receivePort = ReceivePort();
  late ModelCustomizedPlan modelCustomizedPlan;
  final Permission _permission = Permission.location;

  Dio dio = Dio();
  String progress = '';
  late String _deviceId = "";

  static downloadingCallback(id, status, progress) {
    ///Looking up for a send port
    SendPort? sendPort = IsolateNameServer.lookupPortByName("downloading");

    ///ssending the data
    sendPort!.send([id, status, progress]);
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
        // showToast(progress.toString());
        if (Platform.isIOS) {
          showToast(progress.toString());
        }
      },
      deleteOnError: true,
    ).then((_) {
      Navigator.pop(context);
      //showToast(progress.toString());
      OpenFile.open(path);
    });
  }

  Future<String> _getFilePath(String filename) async {
    final dir = await _getDownloadDirectory();
    final savePath = path.join(dir!.path, filename);
    return "${dir.path}/$filename";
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

    // flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    // final android = AndroidInitializationSettings('@mipmap/ic_launcher');
    // final iOS = IOSInitializationSettings();
    // final initSettings = InitializationSettings(android: android, iOS: iOS);

    // flutterLocalNotificationsPlugin.initialize(initSettings);

    // ///register a send port for the other isolates
    // IsolateNameServer.registerPortWithName(
    //     _receivePort.sendPort, "downloading");

    // ///Listening for the data is comming other isolataes
    // _receivePort.listen((message) {
    //   setState(() {
    //     progress = message[2];
    //   });

    //   print(progress + 1110);
    // });

    // FlutterDownloader.registerCallback(downloadingCallback);

    isLoading = true;
    _getLocation();
  }

  Future<dynamic> _onSelectNotification(String json) async {
    final obj = jsonDecode(json);

    if (obj['isSuccess']) {
      OpenFile.open(obj['filePath']);
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: Text('${obj['error']}'),
        ),
      );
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
        // print("locattion" +
        //     _location.latitude.toString() +
        //     "  " +
        //     _location.longitude.toString());
        customizedPlan();
      });
    } on PlatformException catch (err) {
      setState(() {
        _error = err.code;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Customized Plan',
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
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          centerTitle: true,
          // bottom: PreferredSize(
          //     child: Container(
          //       color: AppColors.btnPinkColor,
          //       height: 4.0,
          //     ),
          //     preferredSize: Size.fromHeight(4.0)),
          backgroundColor: AppColors.appBarColor,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 0, 8),
              child: Column(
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
                              backgroundColor: AppColors.btnPinkColor,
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
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'For Trip details and Map trail',
                        style: TextStyle(
                            color: AppColors.textColor,
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 40,
                                width: 100,
                                //margin: EdgeInsets.fromLTRB(40, 0, 0, 0),
                                color: AppColors.btnPinkColor,
                                child: Row(
                                  children: [
                                    const Padding(
                                      padding:
                                          EdgeInsets.fromLTRB(4, 0, 0, 0),
                                      child: Icon(
                                        Icons.my_location,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        // print(body);
                                        // if (Platform.isAndroid) {
                                        //   print(
                                        //       '${googleUrl}lat=${_location.latitude}&long=${_location.longitude}&station=${body}');
                                        //   Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) =>
                                        //             LocationTrailsWebView(
                                        //                 title: '',
                                        //                 url:
                                        //                     '${googleUrl}lat=${_location.latitude}&long=${_location.longitude}&station=${body}')),
                                        //   );
                                        // } else {
                                        //   print(
                                        //       '${googleUrl}lat=${_location.latitude}&long=${_location.longitude}&station=${body}');
                                        //   Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) =>
                                        //             CustomizeTrailWebViewIOS(
                                        //                 title: '',
                                        //                 url:
                                        //                     'https://democheck.in/kolhapur_tourism/map-route.php?lat=18.60012754144917&long=73.76316438314372&station=[{%22lat%22:%2216.889434913475004%22,%22lng%22:%2273.81137340094365%22},{%22lat%22:%2216.803737922848313%22,%22lng%22:%2274.12861630468831%22},{%22lat%22:%2216.732508414439835%22,%22lng%22:%2274.2389297659487%22},{%22lat%22:%2216.46452279130656%22,%22lng%22:%2274.07846249844913%22},{%22lat%22:%2215.90255%22,%22lng%22:%2274.38436%22}]'
                                        //                 // '${googleUrl}lat=${_location.latitude}&long=${_location.longitude}&station=${body}'
                                        //                 )),
                                        //   );
                                        // }
                                        print(body1);
                                        // if (Platform.isAndroid) {
                                        //   FirebaseAnalyticsGA4()
                                        //       .setCurrentScreen(
                                        //           "LocationTrailsWebView",
                                        //           "CustomizedPlanlistScreen");
                                        //   FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                        //       'customizedPlanlistSn_clickhere_btn_click',
                                        //       'CustomizedPlanlistScreen',
                                        //       'CustomizedPlanlistScreen click here button click');
                                        //   Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) =>
                                        //             LocationTrailsWebView(
                                        //                 title: '',
                                        //                 url:
                                        //                     '${googleUrl}lat=${widget.startLat}&long=${widget.startLng}&station=${body1}')),
                                        //   );
                                        // } else {
                                        FirebaseAnalyticsGA4().setCurrentScreen(
                                            "CustomizeTrailWebViewIOS",
                                            "CustomizedPlanlistScreen");
                                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                            'customizedPlanlistSn_clickhere_btn_click',
                                            'CustomizedPlanlistScreen',
                                            'CustomizedPlanlistScreen click here button click');
                                        print(
                                            'G1--->${googleUrl}lat=${widget.startLat}&long=${widget.startLng}&station=$body1');
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  CustomizeTrailWebViewIOS(
                                                      title: '',
                                                      url:
                                                          '${googleUrl}lat=${widget.startLat}&long=${widget.startLng}&station=$body1')),
                                        );
                                        // /}
                                      },
                                      child: const Text(
                                        'Click Here',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontFamily: 'segoe-ui',
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       Container(
                  //         height: 40,
                  //         width: 100,
                  //         //margin: EdgeInsets.fromLTRB(40, 0, 0, 0),
                  //         color: AppColors.btnPinkColor,
                  //         child: Row(
                  //           children: [
                  //             Padding(
                  //               padding: const EdgeInsets.fromLTRB(4, 0, 0, 0),
                  //               child: Icon(
                  //                 Icons.my_location,
                  //                 size: 18,
                  //                 color: Colors.white,
                  //               ),
                  //             ),
                  //             TextButton(
                  //               onPressed: () async {
                  //                 //      createSingleTextPDF();
                  //                 createmultipleTextPdf(dataList);
                  //
                  //                 // print(await file.readAsString());
                  //                 //  _download("_fileName", "pathFile.pdf");
                  //                 print("fifnishpdf");
                  //               },
                  //               child: const Text(
                  //                 'PDF',
                  //                 style: TextStyle(
                  //                     color: Colors.white,
                  //                     fontFamily: 'segoe-ui',
                  //                     fontWeight: FontWeight.w600,
                  //                     fontSize: 12),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(children: [
                  // ConstrainedBox(constraints:
                  // new BoxConstraints(
                  //  minHeight: 5.0,
                  //  maxHeight: 30.0,),

                  // )

                  SizedBox(
                    height: SizeConfig.heightMultiplier * 70,
                    child: dataList != null && dataList!.isNotEmpty
                        ? ListView.builder(
                            itemCount: dataList!.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {},
                                child: CrdCustomizedPlan(
                                  Visitcount: countArray[index],
                                  app_title: 'Customized Plan',
                                  headintTitle: dataList![index].title,
                                  btnText: "Direction",
                                  paraText: dataList![index].description,
                                  subText: 'Historical Monuments',
                                  map_url: dataList![index].map_url,
                                  masterImagesList:
                                      dataList![index].master_images,
                                  dataList: dataList,
                                ),
                              );
                            },
                          )
                        : const Center(
                            child: Text(""),
                          ),
                  ),
                ]),
              ),
            ),
          ],
        ),
        // floatingActionButton: Stack(
        //   children: [
        //     FloatingActionButton.extended(
        //       backgroundColor: AppColors.btnPinkColor,
        //       label: Text(
        //         "Download PDF",style: TextStyle(
        //         color: AppColors.btnTextColor,
        //       ),),
        //       icon: Icon(
        //        Icons.download,
        //        color: Colors.white,
        //      ),
        //       onPressed: () {
        //         download_pdf = modelCustomizedPlan.download_pdf;
        //         print(download_pdf);
        //         startDownloading();
        //       },
        //     ),
        //     Positioned(right: 0.0, top: 0.0, child: Text("")),
        //   ],
        // )
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.btnPinkColor,
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Image.asset(
              AppAssetsConstants.pdf_download,
            ),
          ),
          onPressed: () async {
            // showLoader(context);
            download_pdf = modelCustomizedPlan.download_pdf;
            print(download_pdf);
            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                'customizedPlanlistSn_pdf_icon_click',
                'CustomizedPlanlistScreen',
                'CustomizedPlanlistScreen pdf iconclick');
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

            // startDownloading();
            //
            // _download("abc",
            //     "https://democheck.in/kolhapur_tourism/20220524135948.pdf");
          },
        ));
  }

  Future customizedPlan() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        var string = CrdSubCategory.selectedSubCatList.join(',');
        print(string);
        await UserPreferences.init();
        var map = <String, dynamic>{};
        // if (UserPreferences.getUserId()!.isNotEmpty) {
        //   map["user_id"] = UserPreferences.getUserId();
        // } else {
        //   map["user_id"] = "";
        // }
        map["master_id"] = string;
        map["latitude"] = _location.latitude.toString();
        map["longitude"] = _location.longitude.toString();
        map["device_id"] = _deviceId;
        print("customize_plan($map)");
        showLoader(context);
        _networkUtil
            .post(Uri.parse(customize_plan), body: map)
            .then((dynamic res) {
          try {
            modelCustomizedPlan = ModelCustomizedPlan.fromJson(res);
            if (modelCustomizedPlan.result == "success") {
              dataList = List.empty(growable: true);
              setState(() {
                // totalPlaces = modelCustomizedPlan.total_places;
                // totalDist = modelCustomizedPlan.total_distance;
                // totalTime = modelCustomizedPlan.total_trip_time;
                dataList = modelCustomizedPlan.data;
                for (int i = 0; i < dataList!.length; i++) {
                  count++;
                  countArray.add("Visit $count");
                }
                locationtrailsdataparse();
                // print(countArray.toString());
                // print(dataList.toString());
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
        Navigator.pop(context);
        AppLog.showLog("Error $ex");
      }
    } else {
      Navigator.pop(context);
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  getDirection(url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  locationtrailsdataparse() {
    List<LocationTrailModel> selectedorders = [];
    for (var i = 0; i < dataList!.length; i++) {
      selectedorders.add(LocationTrailModel(
        lat: dataList![i].latitude,
        lng: dataList![i].longitude,
      ));
    }
    List jsonList = [];
    selectedorders.map((item) => jsonList.add(item.toJson())).toList();
    print('G1---jsonList--->$jsonList');
    jsonList.add(LocationTrailModel(
      lat: widget.endLat,
      lng: widget.endLng,
    ));
    print('G1---jsonList1--->$jsonList');

    //Map data =   jsonList;
    //   print(data);
    body1 = json.encode(jsonList);
    print('G1--body1---->$body1');
  }

  Future<void> _download(String fileName, String pathFile) async {
    print("in_download");
    final dir = await _getDownloadDirectory();
    final savePath = path.join(dir!.path, pathFile);
    await _startDownload(savePath, pathFile);
  }

  Future<void> _startDownload(String savePath, String pathFile) async {
    print("startdownload");
    savePath = "20220524135948.pdf";
    // _pathFile = "https://democheck.in/kolhapur_tourism/20220524135948.pdf";
    pathFile = "${base_url_main}20220524135948.pdf";

    Map<String, dynamic> result = {
      'isSuccess': false,
      'filePath': null,
      'error': null,
    };

    try {
      final response = await _dio.download(pathFile, savePath,
          onReceiveProgress: _onReceiveProgress);
      print(response.data.toString());
      print(response.toString());
      result['isSuccess'] = response.statusCode == 200;
      result['filePath'] = savePath;
    } catch (ex) {
      result['error'] = ex.toString();
    } finally {
      await _showNotification();
    }
  }

  Future<void> _showNotification() async {
    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails('your channel id', 'your channel name',
            channelDescription: 'your channel description',
            importance: Importance.max,
            priority: Priority.high,
            ticker: 'ticker');
    const NotificationDetails notificationDetails =
        NotificationDetails(android: androidNotificationDetails);
    // await flutterLocalNotificationsPlugin.show(
    //     id++, 'plain title', 'plain body', notificationDetails,
    //     payload: 'item x');
  }
  // Future<void> _showNotification(Map<String, dynamic> downloadStatus) async {
  //   final android = AndroidNotificationDetails(
  //       'channel id', 'channel name', 'channel description',
  //       priority: Priority.high, importance: Importance.max);
  //   final iOS = IOSNotificationDetails();
  //   final platform = NotificationDetails(android: android, iOS: iOS);
  //   final json = jsonEncode(downloadStatus);
  //   final isSuccess = downloadStatus['isSuccess'];

  //   // await flutterLocalNotificationsPlugin.show(
  //   //     0, // notification id
  //   //     isSuccess ? 'Success' : 'Failure',
  //   //     isSuccess
  //   //         ? 'File has been downloaded successfully!'
  //   //         : 'There was an error while downloading the file.',
  //   //     platform,
  //   //     payload: json);
  // }

  void _onReceiveProgress(int received, int total) {
    if (total != -1) {
      setState(() {
        //   _progress = (received / total * 100).toStringAsFixed(0) + "%";
      });
    }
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

  Future<void> createSingleTextPDF() async {
    const String paragraphText = "123";
// Create a new PDF document.
    final PdfDocument document = PdfDocument();
// Add a new page to the document.
    final PdfPage page = document.pages.add();
// Create a new PDF text element class and draw the flow layout text.
    for (int i = 0; i < dataList!.length; i++) {
      print("object");
      PdfOrderedList(
              items: PdfListItemCollection(<String>[
                'Mammals',
                'Reptiles',
                'Birds',
                'Insects',
                'Aquatic Animals'
              ]),
              font: PdfStandardFont(PdfFontFamily.timesRoman, 20,
                  style: PdfFontStyle.italic),
              indent: 20,
              format: PdfStringFormat(lineSpacing: 10))
          .draw(page: document.pages.add(), bounds: const Rect.fromLTWH(0, 20, 0, 0));
    }
    // List<int> bytes = document.save();
    Future<List<int>> bytes = document.save();

//Disposes the document
    document.dispose();
    //Get the external storage directory
    Directory directory = (await getApplicationDocumentsDirectory());
//Get the directory path
    String path = directory.path;
//Create an empty file to write the PDF data
    File file = File('$path/output.pdf');
//Write the PDF data
    await file.writeAsBytes(bytes as List<int>, flush: true);
//Open the PDF document in mobile
    OpenFile.open('$path/output.pdf');
  }

  Future<void> createmultipleTextPdf(List<DataCustomizedNew>? dataList) async {
    _drawPdfSubList();
  }

  Future<void> _drawPdfSubList() async {
    //Create a new PDF document
    PdfDocument document = PdfDocument();

//Adds a page to the document
    PdfPage page = document.pages.add();
    var size = page.graphics.clientSize;

//Create font
    PdfFont font = PdfStandardFont(PdfFontFamily.helvetica, 16);
    PdfStringFormat format = PdfStringFormat(lineSpacing: 10);

    PdfListItemCollection titleItem = PdfListItemCollection([]);
    PdfListItemCollection titleDescription = PdfListItemCollection([]);
    PdfUnorderedList uList = PdfUnorderedList();
    PdfUnorderedList ulistDesc = PdfUnorderedList();
    List<String>? items = [];
    List<String>? items_2 = [];

    for (int i = 0; i < dataList!.length; i++) {
      items.add("${dataList![i].title}\n");
      items_2.add(dataList![i].description);

      titleItem = PdfListItemCollection(items);
      titleDescription = PdfListItemCollection(items_2);
//
// //Create unordered sub list
//       uList.items[i].subList = PdfUnorderedList(
//           items: title_description,
//           font: font,
//           format: format,
//           style: PdfUnorderedMarkerStyle.none);

//
// //Create unordered sub list
//       uList.items[1].subList = PdfUnorderedList(
//           items: title_item,
//           font: font,
//           format: format,
//           style: PdfUnorderedMarkerStyle.none);

//Draw unordered list with sub list
    }

//Create ordered list
    PdfUnorderedList oList = PdfUnorderedList(
        items: titleItem,
        font: PdfStandardFont(
          PdfFontFamily.timesRoman,
          15,
        ),
        format: format,
        style: PdfUnorderedMarkerStyle.asterisk);

//Create ordered sub list
    for (int j = 0; j < titleItem.count; j++) {
      oList.items[j].subList = PdfUnorderedList(
        text: titleDescription[j].text,
        font: PdfStandardFont(
          PdfFontFamily.timesRoman,
          10,
          style: PdfFontStyle.regular,
        ),
        format: format,
        style: PdfUnorderedMarkerStyle.none,
      );
    }

    oList.draw(
        page: page, bounds: Rect.fromLTWH(0, 0, size.width, size.height));

    PdfListItemCollection item_3 = PdfListItemCollection([]);

//Create a string format

// //Create ordered list
//     PdfOrderedList oList =
//         PdfOrderedList(items: item, font: font, format: format);
//
// //Create ordered sub list
//     oList.items[0].subList = PdfOrderedList(
//         items: item_2, font: font, format: format, markerHierarchy: true);

// //Create ordered sub list
//     oList.items[1].subList = PdfOrderedList(
//         items: item_3, font: font, format: format, markerHierarchy: true);

//Draw ordered list with sub list
//     oList.draw(
//         page: page,
//         bounds: Rect.fromLTWH(
//             0, 10, page.getClientSize().width, page.getClientSize().height));

//Create unordered list

//Saves the document
//    File('Output.pdf').writeAsBytes(document.save());
    Future<List<int>> bytes = document.save();

//Disposes the document
    document.dispose();
    //Get the external storage directory
    Directory directory = (await getApplicationDocumentsDirectory());
//Get the directory path
    String path = directory.path;
//Create an empty file to write the PDF data
    File file = File('$path/output.pdf');
//Write the PDF data
    await file.writeAsBytes(bytes as List<int>, flush: true);
//Open the PDF document in mobile
    OpenFile.open('$path/output.pdf');
  }

  Future<void> _drawList() async {
    //Create a new document
    PdfDocument document = PdfDocument();
    //Add a new page to the document
    PdfPage page = document.pages.add();

    var size = page.graphics.clientSize;
    //Create an unordered list
    PdfUnorderedList list = PdfUnorderedList();
    // PdfUnorderedList list_img = PdfUnorderedList();
    //Set the marker style
    // list.marker.style = PdfUnorderedMarkerStyle.disk;
    //Set the font
    list.font = PdfStandardFont(PdfFontFamily.helvetica, 12);
    //Set a string format
    list.stringFormat = PdfStringFormat(lineSpacing: 15);
    //Set the list indent
    list.indent = 10;
    //Set the text-indent
    // list.textIndent = 10;

    //Add items to the list
    for (int i = 0; i < dataList!.length; i++) {
      for (int j = 0; j < dataList![i].master_images!.length; j++) {
        var url = "${dataList![i].master_images![0].path}/${dataList![i].master_images![0].image}";
        var response = await get(Uri.parse(url));
        var data = response.bodyBytes;

        //Load image data into PDF bitmap object
        PdfBitmap image = PdfBitmap(data);

        document.pages
            .add()
            .graphics
            .drawImage(image, const Rect.fromLTWH(0, 0, 500, 200));
        break;
      }
    }

    //Add items to the list
    for (int i = 0; i < dataList!.length; i++) {
      list.items.add(PdfListItem(
        text: dataList![i].title,
        font: PdfStandardFont(
          PdfFontFamily.timesRoman,
          20,
          style: PdfFontStyle.italic,
        ),
      ));

      list.items.add(PdfListItem(
          text: dataList![i].description,
          font: PdfStandardFont(PdfFontFamily.helvetica, 15)));
    }
    list.draw(page: page, bounds: Rect.fromLTWH(0, 0, size.width, size.height));

    // Save and Dispose the document

    Future<List<int>> bytes = document.save();
    document.dispose();
    //Get the external storage directory
    Directory directory = (await getApplicationDocumentsDirectory());
//Get the directory path
    String path = directory.path;
//Create an empty file to write the PDF data
    File file = File('$path/output.pdf');
//Write the PDF data
    await file.writeAsBytes(bytes as List<int>, flush: true);
//Open the PDF document in mobile
    OpenFile.open('$path/output.pdf');
  }

  //Create PDF grid and return
  PdfGrid getGrid() {
    //Create a PDF grid
    final PdfGrid grid = PdfGrid();
    //Secify the columns count to the grid.
    grid.columns.add(count: 5);
    //Create the header row of the grid.
    final PdfGridRow headerRow = grid.headers.add(1)[0];
    //Set style
    headerRow.style.backgroundBrush = PdfSolidBrush(PdfColor(68, 114, 196));
    headerRow.style.textBrush = PdfBrushes.white;
    headerRow.cells[0].value = 'Product Id';
    headerRow.cells[0].stringFormat.alignment = PdfTextAlignment.center;
    headerRow.cells[1].value = 'Product Name';
    headerRow.cells[2].value = 'Price';
    headerRow.cells[3].value = 'Quantity';
    headerRow.cells[4].value = 'Total';
    //Add rows
    addProducts('CA-1098', 'AWC Logo Cap', 8.99, 2, 17.98, grid);
    addProducts('LJ-0192', 'Long-Sleeve Logo Jersey,M', 49.99, 3, 149.97, grid);
    addProducts('So-B909-M', 'Mountain Bike Socks,M', 9.5, 2, 19, grid);
    addProducts('LJ-0192', 'Long-Sleeve Logo Jersey,M', 49.99, 4, 199.96, grid);
    addProducts('FK-5136', 'ML Fork', 175.49, 6, 1052.94, grid);
    addProducts('HL-U509', 'Sports-100 Helmet,Black', 34.99, 1, 34.99, grid);
    //Apply the table built-in style
    grid.applyBuiltInStyle(PdfGridBuiltInStyle.listTable4Accent5);
    //Set gird columns width
    grid.columns[1].width = 200;
    for (int i = 0; i < headerRow.cells.count; i++) {
      headerRow.cells[i].style.cellPadding =
          PdfPaddings(bottom: 5, left: 5, right: 5, top: 5);
    }
    for (int i = 0; i < grid.rows.count; i++) {
      final PdfGridRow row = grid.rows[i];
      for (int j = 0; j < row.cells.count; j++) {
        final PdfGridCell cell = row.cells[j];
        if (j == 0) {
          cell.stringFormat.alignment = PdfTextAlignment.center;
        }
        cell.style.cellPadding =
            PdfPaddings(bottom: 5, left: 5, right: 5, top: 5);
      }
    }
    return grid;
  }

  //Create and row for the grid.
  void addProducts(String productId, String productName, double price,
      int quantity, double total, PdfGrid grid) {
    final PdfGridRow row = grid.rows.add();
    row.cells[0].value = productId;
    row.cells[1].value = productName;
    row.cells[2].value = price.toString();
    row.cells[3].value = quantity.toString();
    row.cells[4].value = total.toString();
  }

  static Widget buildTotal() {
    return Container(
      alignment: Alignment.centerRight,
      child: Row(
        children: [
          const Spacer(flex: 6),
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildText(
                  title: 'Net total',
                  value: "1",
                  unite: true,
                ),
                buildText(
                  title: 'Vat ${100} %',
                  value: "2",
                  unite: true,
                ),
                const Divider(),
                buildText(
                  title: 'Total amount due',
                  titleStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  value: "3",
                  unite: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static buildText({
    required String title,
    required String value,
    double width = double.infinity,
    TextStyle? titleStyle,
    bool unite = false,
  }) {
    final style = titleStyle ?? const TextStyle(fontWeight: FontWeight.bold);

    return SizedBox(
      width: width,
      child: Column(
        children: [
          Expanded(child: Text(title, style: style)),
          Text(value, style: unite ? style : null),
        ],
      ),
    );
  }

/*
  Future<void> requestPermission(Permission permission) async {
    final status = await permission.request();

    setState(() {
      print(status);
      _permissionStatus = status;
      if (_permissionStatus == PermissionStatus.permanentlyDenied &&
          Platform.isAndroid) {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return StatefulBuilder(builder: (context, setState) {
                return AlertDialog(
                  contentPadding: EdgeInsets.all(0),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  content: Container(
                    decoration: new BoxDecoration(
                        borderRadius:
                        new BorderRadius.all(Radius.circular(20))),
                    padding: EdgeInsets.only(bottom: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Container(
                            decoration: new BoxDecoration(
                                color: appPrimaryColor,
                                borderRadius: new BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20))),
                            padding: EdgeInsets.all(15),
                            child: Text(
                              'Permission',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white),
                            )),
                        Container(
                          padding: const EdgeInsets.only(top: 30, bottom: 20),
                          margin: EdgeInsets.only(left: 20, right: 20),
                          child: Text(
                            'For the Step count you need to allow the Activity Recognition Permission. Please enable it from the app setting.',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Container(
                                  padding: EdgeInsets.only(left: 25, right: 25),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(20))),
                                  child: RaisedButton(
                                    color: Colors.green,
                                    textColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(20.0)),
                                    child: Text('Ok'),
                                    onPressed: () {
                                      setState(() {
                                        Navigator.pop(context);
                                      });
                                    },
                                  )),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              });
            });
      }
      print(_permissionStatus);
    });
  }
*/
}
