import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;
// import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as cs;
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kolhapur_tourism/model/model_current_event.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_login_screen.dart';
import 'package:kolhapur_tourism/ui/Dashboard/comming_soon.dart';
import 'package:kolhapur_tourism/ui/Dashboard/eventScreen.dart';
import 'package:kolhapur_tourism/ui/Dashboard/pdfshow.dart';
import 'package:kolhapur_tourism/ui/Dashboard/ui_home_screen.dart';
import 'package:kolhapur_tourism/ui/Dashboard/ui_web_view_facebook.dart';
import 'package:kolhapur_tourism/ui/Dashboard/ui_web_view_twitter.dart';
import 'package:kolhapur_tourism/ui/DaysPlan/DaysPlanNew.dart';
import 'package:kolhapur_tourism/ui/HelpAndSupport/ui_help_and_support.dart';
import 'package:kolhapur_tourism/ui/NewsAndEvents/ui_news_details.dart';
import 'package:kolhapur_tourism/ui/NewsAndEvents/ui_news_events_screen.dart';
import 'package:kolhapur_tourism/ui/Profile/ui_edit_profile.dart';
import 'package:kolhapur_tourism/ui/emegency_services/ui_emergency_services.dart';
import 'package:kolhapur_tourism/ui/kolhapur_darshan/ui_kolhapur_darshan.dart';
import 'package:kolhapur_tourism/ui/languageTranslator/ui_language_translator.dart';
import 'package:kolhapur_tourism/ui/languageTranslator/ui_language_translator_iOS.dart';
import 'package:kolhapur_tourism/ui/planYourTrip/crd_plan_trip.dart';
import 'package:kolhapur_tourism/ui/planYourTrip/ui_plan_trip.dart';
import 'package:kolhapur_tourism/ui/topPlaces/ui_top_places.dart';
import 'package:kolhapur_tourism/ui/waysToTravel/card_WaysToTravel.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../model/model_appointment_list.dart';
import '../../util/CustomDialog.dart';
import '../../util/app_util_config.dart';
import '../../util/loader.dart';
import '../../util/network_util.dart';
import '../../util/size_config.dart';
import '../../util/user_preferences.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kolhapur_tourism/model/model_near_me_locations.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return DashboardState();
  }
}

class DashboardState extends State<Dashboard> {
  LatLng showLocation =
      const LatLng(18.6002095, 73.7633162); //location to show in map
  final Set<Marker> markers = {};
  List<NearMeLocations> _nearMeLocationsList = List.empty(growable: true);
  NearMeLocationsCallBack? objNearMeLoc;
  List<BannerModel> _appointmentlistdata = List.empty(growable: true);
  List<CurrentEventsList> _currentEventListList = List.empty(growable: true);
  late AppointmentCallBack dashboardDetailsCallBack;

  late LatLng currentPostion;

  final Permission _permission = Permission.activityRecognition;
  //PermissionStatus _permissionStatus = PermissionStatus.denied;
  bool shouldPop = true;
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  final NetworkUtil _networkUtil = NetworkUtil();
  int currentIndex = 0;
  late String userId, todaySteps, fcmToken;
  int counter = 1;
  bool isLogin = false;
  bool isIOSFirstTime = true;
  final cs.CarouselController _controller = cs.CarouselController();
  bool _isLogin = false;
  late String _deviceId = "";

  Location location = Location();
  late LocationData _location;
  late String _error;
  late LoginCallBackModelOTP _userModel;

  List<T> map<T>(List list, Function handler) {
    List<T> result = [];
    for (var i = 0; i < list.length; i++) {
      result.add(handler(i, list[i]));
    }
    return result;
  }

  @override
  void initState() {
    super.initState();

    _getUserModelDataFromSP();
    _getDashBoardData();
    getCurrentEventAPIClicked();
    _getLocation();
  }

  _getUserModelDataFromSP() async {
    UserPreferences.init();
    setState(() {
      try {
        _isLogin = UserPreferences.getUserLogin()!;
        Map<String, dynamic> map =
            json.decode(UserPreferences.getUserModelData()!);
        print('Map = $map');
        _userModel = LoginCallBackModelOTP.fromJson(map);
        print('g1--->${_userModel.data.profile_pic}');
         _deviceId = UserPreferences.getDeviceId()!;
        // _users = Users.fromJson(map);
      } catch (e) {
        print(e.toString());
      }
    });
  }

  void checkServiceStatus(BuildContext context, Permission permission) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text((await permission.status).toString()),
    ));
  }

  Future _onBackPressed() {
    return showDialog(
      context: context,
      builder: (BuildContext context) => CustomDialog(title: "main_dashboard"),
    );
  }

  @override
  Widget build(BuildContext context) {
    late GoogleMapController mapController;
    const LatLng center = LatLng(45.521563, -122.677433);

    void onMapCreated(GoogleMapController controller) {
      mapController = controller;
    }

    int selectedIndex = 0;
    PageController pageController = PageController(initialPage: 1);
    final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();

    // _isLogin();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    return WillPopScope(
      //onWillPop: _onBackPressed,
      onWillPop: () async {
        return shouldPop;
      },
      child:  SafeArea(
        top: false,
        bottom: true,
        child: Scaffold(
        
          backgroundColor: AppColors.btnTextColor,
          resizeToAvoidBottomInset: false,
          
          appBar: AppBar(
             automaticallyImplyLeading: false, 
            actions: <Widget>[
              Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Center(
                    child: Image.asset(
                      AppAssetsConstants.KTLogo,
                      height: 19,
                      fit: BoxFit.cover,
                    ),
                  )),
              const Expanded(child: Text('')),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                            'dashboardSn_sos_icon_click',
                            'DashboardScreen',
                            'DashboardScreen sos icon Click');
                        FirebaseAnalyticsGA4().setCurrentScreen(
                            "EmergencyServicesScreen", "DashboardScreen");
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const EmergencyServices()),
                        );
                      },
                      child: Container(
                        width: 35.0,
                        height: 35.0,
                        decoration: BoxDecoration(
                            color: AppColors.pink_circle, shape: BoxShape.circle),
                        child: Center(
                          child: Text(
                            'SOS',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                color: AppColors.btnTextColor),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    _isLogin
                        ? Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Container(
                                width: 35.0,
                                height: 35.0,
                                decoration: const BoxDecoration(
                                    // color: AppColors.blue_circle,
                                    shape: BoxShape.circle),
                                child:
                                    InkWell(
                                        onTap: () {
                                          showMenu(
                                              context: context,
                                              position:
                                                  const RelativeRect.fromLTRB(
                                                      100, 90, 0, 40),
                                              items: [
                                                PopupMenuItem<String>(
                                                  value: 'share',
                                                  child: TextButton(
                                                    onPressed: () {
                                                        Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (BuildContext
                                                                  context) =>
                                                              const EditProfile(),
                                                        ),
                                                      );
                                                      FirebaseAnalyticsGA4()
                                                          .sendAnalyticsEvent(
                                                              'dashboardSn_profile_icon_click',
                                                              'DashboardScreen',
                                                              'DashboardScreen profile setting icon Click');
                                                      FirebaseAnalyticsGA4()
                                                          .setCurrentScreen(
                                                              "EditProfileScreen",
                                                              "DashboardScreen");
                                                    
                                                    },
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                          AppAssetsConstants
                                                              .profile_dash,
                                                          height: 35,
                                                          width: 35,
                                                          fit: BoxFit.fill,
                                                        ),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text(
                                                          'Profile Setting',
                                                          style: TextStyle(
                                                              fontSize: 15,
                                                              color: AppColors
                                                                  .textColor,
                                                              fontFamily:
                                                                  'segoe-ui',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                PopupMenuItem<String>(
                                                  child: TextButton(
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                            AppAssetsConstants
                                                                .help_dash,
                                                            height: 35,
                                                            width: 35),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text(
                                                          'Help & Support',
                                                          style: TextStyle(
                                                              fontSize: 15,
                                                              color: AppColors
                                                                  .textColor,
                                                              fontFamily:
                                                                  'segoe-ui',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ],
                                                    ),
                                                    onPressed: () {
                                                      FirebaseAnalyticsGA4()
                                                          .sendAnalyticsEvent(
                                                              'dashboardSn_helpsupport_icon_click',
                                                              'DashboardScreen',
                                                              'DashboardScreen help support icon Click');
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                const HelpAndSupport()),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                PopupMenuItem<String>(
                                                  child: TextButton(
                                                    child: Row(
                                                      children: [
                                                        Image.asset(
                                                            AppAssetsConstants
                                                                .logout,
                                                            height: 35,
                                                            width: 35),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text(
                                                          'Logout',
                                                          style: TextStyle(
                                                              fontSize: 15,
                                                              color: AppColors
                                                                  .textColor,
                                                              fontFamily:
                                                                  'segoe-ui',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                        ),
                                                      ],
                                                    ),
                                                    onPressed: () {
                                                      FirebaseAnalyticsGA4()
                                                          .sendAnalyticsEvent(
                                                              'dashboardSn_logout_icon_click',
                                                              'DashboardScreen',
                                                              'DashboardScreen logout icon Click');
        
                                                      showAlert();
                                                    },
                                                  ),
                                                ),
                                              ]);
                                        },
                                        child: _isLogin
                                            ? _userModel.data.profile_pic !=
                                                        null ||
                                                    _userModel.data.profile_pic
                                                        .isNotEmpty
                                                ? CachedNetworkImage(
                                                    height: 50,
                                                    width: 50,
                                                    imageUrl: _userModel
                                                        .data.profile_pic,
                                                    imageBuilder: (context,
                                                            imageProvider) =>
                                                        Stack(
                                                      children: [
                                                        CircleAvatar(
                                                          radius: 18,
                                                          backgroundImage:
                                                              imageProvider,
                                                        )
                                                      ],
                                                    ),
                                                    placeholder: (context, url) =>
                                                        const CircleAvatar(
                                                            backgroundColor:
                                                                Colors.white,
                                                            radius: 18,
                                                            child: Center(
                                                                child:
                                                                    CircularProgressIndicator())),
                                                    errorWidget: (context, url,
                                                            error) =>
                                                        CircleAvatar(
                                                            backgroundColor:
                                                                Colors.white,
                                                            radius: 18,
                                                            child: Image.asset(
                                                                AppAssetsConstants
                                                                    .profileImg)),
                                                  )
                                                : Image.asset(
                                                    AppAssetsConstants.profileImg)
                                            : Text(
                                                '',
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w900,
                                                    color:
                                                        AppColors.btnTextColor),
                                              ))
        
                                ),
                          )
                        : Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Container(
                              width: 35.0,
                              height: 35.0,
                              decoration: BoxDecoration(
                                  color: AppColors.blue_circle,
                                  shape: BoxShape.circle),
                              child: Center(
                                child: TextButton(
                                    onPressed: () {
                                      showMenu(
                                          context: context,
                                          position: const RelativeRect.fromLTRB(
                                              100, 90, 0, 40),
                                          items: [
                                            PopupMenuItem<String>(
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                      AppAssetsConstants
                                                          .help_dash,
                                                      height: 35,
                                                      width: 35),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  TextButton(
                                                    child: Text(
                                                      'Help & Support',
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color:
                                                              AppColors.textColor,
                                                          fontFamily: 'segoe-ui',
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                    onPressed: () {
                                                      FirebaseAnalyticsGA4()
                                                          .setCurrentScreen(
                                                              "HelpAndSupportScreen",
                                                              "DashboardScreen");
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                const HelpAndSupport()),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                            PopupMenuItem<String>(
                                              child: TextButton(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        AppAssetsConstants.logout,
                                                        height: 35,
                                                        width: 35),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Text(
                                                      'Login',
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color:
                                                              AppColors.textColor,
                                                          fontFamily: 'segoe-ui',
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ],
                                                ),
                                                onPressed: () {
                                                  FirebaseAnalyticsGA4()
                                                      .setCurrentScreen(
                                                          "LoginScreen",
                                                          "DashboardScreen");
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            const LoginScreen()),
                                                  );
                                                },
                                              ),
                                            ),
                                          ]);
                                    },
                                    child: Container(
                                      child: const Icon(
                                          Icons.account_circle_rounded),
                                    )),
                              ),
                            ),
                          )
                  ],
                ),
              ),
            ],
            bottom: PreferredSize(
                preferredSize: const Size.fromHeight(4.0),
                child: Container(
                  color: AppColors.btnPinkColor,
                  height: 4.0,
                )),
            backgroundColor: AppColors.appBarColor,
          ),
          body: SingleChildScrollView(
            child: Container(
              decoration: const BoxDecoration(),
              child: Column(children: <Widget>[
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                      child: Text(
                        'Latest News and Updates',
                        style: TextStyle(
                            color: AppColors.btnPinkColor,
                            fontFamily: 'segoe',
                            fontWeight: FontWeight.w800,
                            fontSize: 16),
                      ),
                    ),
                    const Expanded(child: Text('')),
                    TextButton(
                      onPressed: () {
                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                            'dashboardSn_viewall_btn_click',
                            'DashboardScreen',
                            'DashboardScreen View all Button Click');
                        FirebaseAnalyticsGA4().setCurrentScreen(
                            "NewsEventsScreen", "DashboardScreen");
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                const NewsEventsScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'View All',
                        style: TextStyle(
                            color: AppColors.btnPinkColor,
                            fontFamily: 'segoe',
                            fontWeight: FontWeight.w800,
                            fontSize: 10),
                      ),
                    ),
                    // Icon(Icons.arrow_forward, size: 15,
                    //   color: AppColors.btnPinkColor,),
                  ],
                ),
                Column(
                  children: [
                    _appointmentlistdata.isNotEmpty
                        ? cs.CarouselSlider.builder(
                            itemCount: _appointmentlistdata.length,
                            options: cs.CarouselOptions(
                                autoPlay: false,
                                enlargeCenterPage: true,
                                // aspectRatio: 16/9,
                                viewportFraction: 1),
                            itemBuilder: (context, index, realIdx) {
                              currentIndex = index;
                              return Stack(
                                children: [
                                  Container(
                                    //height: 200,
                                    margin: const EdgeInsets.only(
                                        left: 10, right: 10, bottom: 0, top: 2),
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                      image: NetworkImage(
                                          _appointmentlistdata[index].path +
                                              "/" +
                                              _appointmentlistdata[index].photo),
                                      fit: BoxFit.cover,
                                    )),
                                  ),
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom: 0,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.btnPinkColor
                                            .withOpacity(0.7),
                                        // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12),bottomRight: Radius.circular(12))
                                      ),
                                      margin: const EdgeInsets.only(
                                          left: 10, right: 10, bottom: 0, top: 2),
                                      child: Column(children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10.0, top: 5),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 300,
                                                child: Text(
                                                    _appointmentlistdata
                                                            .isNotEmpty
                                                        ? _appointmentlistdata[
                                                                currentIndex]
                                                            .text
                                                        : "",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    textAlign: TextAlign.start,
                                                    style: const TextStyle(
                                                        color: Colors.white,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 12)),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 8, right: 8, bottom: 5),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                    _appointmentlistdata
                                                            .isNotEmpty
                                                        ? _appointmentlistdata[
                                                                currentIndex]
                                                            .description
                                                        : 'Maharashtra Legislative Assembly Live broadcast (Budget Session, March 22, Mumbai)',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 2,
                                                    textAlign: TextAlign.start,
                                                    style: const TextStyle(
                                                        color: Colors.white,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 11)),
                                              ),
                                              SizedBox(
                                                height: 30,
                                                child: TextButton(
                                                  style: TextButton.styleFrom(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 5),
                                                      shape: RoundedRectangleBorder(
                                                          side: BorderSide(
                                                              color: AppColors
                                                                  .btnTextColor),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.0))),
                                                  onPressed: () {
                                                    // MaterialPageRoute(
                                                    //     builder: (context) =>
                                                    //         NewsDetails(
                                                    //           title : _appointmentlistdata[index].text,
                                                    //           descritption : _appointmentlistdata[index].description,
                                                    //           konwmore: _appointmentlistdata[index].knowmore,
                                                    //           images : _appointmentlistdata[index].path+"/"+_appointmentlistdata[index].photo,
                                                    //
                                                    //         ));
                                                  },
                                                  child: TextButton.icon(
                                                      label: Text(
                                                        'Read More',
                                                        style: TextStyle(
                                                            fontSize: 10,
                                                            color: AppColors
                                                                .btnTextColor),
                                                      ),
                                                      icon: Icon(
                                                        Icons.arrow_forward_sharp,
                                                        color: AppColors
                                                            .btnTextColor,
                                                        size: 10,
                                                      ),
                                                      onPressed: () {
                                                        // MaterialPageRoute(
                                                        //     builder: (context) =>
                                                        //         NewsDetails(
                                                        //           title : _appointmentlistdata[index].text,
                                                        //           descritption : _appointmentlistdata[index].description,
                                                        //           konwmore: _appointmentlistdata[index].knowmore,
                                                        //           images : _appointmentlistdata[index].path+"/"+_appointmentlistdata[index].photo,
                                                        //         ));
                                                        FirebaseAnalyticsGA4()
                                                            .sendAnalyticsEvent(
                                                                'dashboardSn_readmore_btn_click',
                                                                'DashboardScreen',
                                                                'DashboardScreen Read More ButtonClick');
                                                        FirebaseAnalyticsGA4()
                                                            .setCurrentScreen(
                                                                "NewsDetailsScreen",
                                                                "DashboardScreen");
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (BuildContext
                                                                    context) =>
                                                                NewsDetails(
                                                              title:
                                                                  _appointmentlistdata[
                                                                          index]
                                                                      .text,
                                                              konwmore:
                                                                  _appointmentlistdata[
                                                                          index]
                                                                      .knowmore,
                                                              descritption:
                                                                  _appointmentlistdata[
                                                                          index]
                                                                      .description,
                                                              images: _appointmentlistdata[
                                                                          index]
                                                                      .path +
                                                                  "/" +
                                                                  _appointmentlistdata[
                                                                          index]
                                                                      .photo,
                                                            ),
                                                          ),
                                                        );
                                                      }),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                    ),
                                  )
                                ],
                              );
                            },
                          )
                        : Container(),
                  ],
                ),
                InkWell(
                  onTap: () {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'event_btn_click',
                        'DashboardScreen',
                        'DashboardScreen custom event button Click');
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("events", "DashboardScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => EventScreen(
                          currentEventListList: _currentEventListList,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 50,
                    margin: const EdgeInsets.only(
                        left: 30, right: 30, bottom: 10, top: 10),
                    decoration: const BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.all(
                        Radius.circular(25.0),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.fromLTRB(5, 0, 5, 5),
                      child: Center(
                        child: Text(
                          'Important ongoing events',
                          style: TextStyle(fontSize: 17, color: appWhiteColor),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 29,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
                    child: Row(
                      children: [
                        Expanded(
                            flex: 1,
                            child: Column(
                              children: [
                                // Container(
                                //   height: SizeConfig.heightMultiplier * 14.1,
                                //   child: new Card(
                                //     color: Color(0xFF41C626),
                                //     shape: RoundedRectangleBorder(
                                //       borderRadius:
                                //       BorderRadius.all(Radius.circular(5)),
                                //       side:
                                //       BorderSide(color: Color(0xFF41C626)),
                                //     ),
                                //     child: Container(
                                //       child: InkWell(
                                //         onTap: () {
                                //           Navigator.push(
                                //             context,
                                //             MaterialPageRoute(
                                //                 builder: (context) =>
                                //                     BookAGuideScreen()),
                                //           );
                                //         },
                                //         child: Center(
                                //           child: Column(
                                //             mainAxisAlignment:
                                //             MainAxisAlignment.center,
                                //             children: [
                                //               Image.asset(
                                //                 AppAssetsConstants
                                //                     .travel_guide_dashboard,
                                //                 height: 40,
                                //                 width: 40,
                                //               ),
                                //               Padding(
                                //                 padding: const EdgeInsets.only(
                                //                     left: 2,
                                //                     right: 2,
                                //                     bottom: 2,
                                //                     top: 10),
                                //                 child: Center(
                                //                   child: Text(
                                //                     "Book A Guide",
                                //                     textAlign:
                                //                     TextAlign.justify,
                                //                     style: TextStyle(
                                //                         fontSize: 10,
                                //                         fontFamily: 'segoe-ui',
                                //                         fontWeight:
                                //                         FontWeight.w400,
                                //                         color: AppColors
                                //                             .btnTextColor),
                                //                   ),
                                //                 ),
                                //               )
                                //             ],
                                //           ),
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                SizedBox(
                                  height: SizeConfig.heightMultiplier * 28,
                                  // height: 245,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 2, right: 2, bottom: 0, top: 0),
                                    child: Card(
                                      color: const Color(0xFF8FA214),
                                      shape: const RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(5)),
                                        side:
                                            BorderSide(color: Color(0xFF8FA214)),
                                      ),
                                      child: Container(
                                        child: InkWell(
                                          onTap: () async {
                                            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                                'dashboardSn_plan_tour_icon_click',
                                                'DashboardScreen',
                                                'DashboardScreen plan your tour icon Click');
                                            FirebaseAnalyticsGA4()
                                                .setCurrentScreen(
                                                    "PlanTripScreen",
                                                    "DashboardScreen");
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const PlanTrip()),
                                            );
                                          },
                                          child: Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  AppAssetsConstants
                                                      .plan_trip_dashboardmGIF,
                                                  height: 130,
                                                  width: 150,
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: 2,
                                                      right: 2,
                                                      bottom: 2,
                                                      top: 0),
                                                  child: Center(
                                                    child: Text(
                                                      "Plan Your Tour",
                                                      textAlign:
                                                          TextAlign.justify,
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          fontFamily: 'segoe-ui',
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: AppColors
                                                              .btnTextColor),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
        
                                // Container(
                                //   height: SizeConfig.heightMultiplier * 14.1,
                                //   child: Card(
                                //     color: Color(0xFF41C626),
                                //     shape: const RoundedRectangleBorder(
                                //       borderRadius:
                                //           BorderRadius.all(Radius.circular(5)),
                                //       side: BorderSide(color: Color(0xFF41C626)),
                                //     ),
                                //     child: Container(
                                //       child: InkWell(
                                //         onTap: () {
                                //           FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                //               'dashboardSn_language_translator_icon',
                                //               'DashboardScreen',
                                //               'DashboardScreen language translator icon Click');
                                //           _launchURL_Language_Translator();
                                //           // Navigator.push(
                                //           //   context,
                                //           //   MaterialPageRoute(
                                //           //       builder: (context) =>
                                //           //           LanguageTranslator(
                                //           //               title: '', url: '')),
                                //           // );
                                //         },
                                //         child: Center(
                                //           child: Column(
                                //             mainAxisAlignment:
                                //                 MainAxisAlignment.center,
                                //             children: [
                                //               Image.asset(
                                //                 AppAssetsConstants.lang_dashboard,
                                //                 height: 40,
                                //                 width: 40,
                                //               ),
                                //               Padding(
                                //                 padding: const EdgeInsets.only(
                                //                     left: 2,
                                //                     right: 2,
                                //                     bottom: 2,
                                //                     top: 10),
                                //                 child: Center(
                                //                   child: Text(
                                //                     "Language Translator",
                                //                     textAlign: TextAlign.justify,
                                //                     style: TextStyle(
                                //                         fontSize: 10,
                                //                         fontFamily: 'segoe-ui',
                                //                         fontWeight:
                                //                             FontWeight.w400,
                                //                         color: AppColors
                                //                             .btnTextColor),
                                //                   ),
                                //                 ),
                                //               )
                                //             ],
                                //           ),
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ],
                            )),
                        Expanded(
                            flex: 1,
                            child: Column(
                              children: [
                                SizedBox(
                                  height: SizeConfig.heightMultiplier * 14.1,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 2, right: 2, bottom: 2, top: 2),
                                    child: Card(
                                      color: const Color(0xFFA831CD),
                                      shape: const RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(5)),
                                        side:
                                            BorderSide(color: Color(0xFFA831CD)),
                                      ),
                                      child: Container(
                                        child: InkWell(
                                          onTap: () {
                                            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                                'dashboardSn_top10_icon_click',
                                                'DashboardScreen',
                                                'DashboardScreen Top 10 List icon Click');
                                            FirebaseAnalyticsGA4()
                                                .setCurrentScreen(
                                                    "TopPlacesScreen",
                                                    "DashboardScreen");
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const TopPlaces()),
                                            );
                                          },
                                          child: Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  AppAssetsConstants.travel_guide,
                                                  height: 40,
                                                  width: 40,
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: 2,
                                                      right: 2,
                                                      bottom: 2,
                                                      top: 10),
                                                  child: Center(
                                                    child: Text(
                                                      "Top 10 Lists",
                                                      textAlign:
                                                          TextAlign.justify,
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          fontFamily: 'segoe-ui',
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: AppColors
                                                              .btnTextColor),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                // Container(
                                //   height: SizeConfig.heightMultiplier * 14.1,
                                //   child: Padding(
                                //     padding: const EdgeInsets.only(
                                //         left: 2, right: 2, bottom: 2, top: 2),
                                //     child: Card(
                                //       color: Color(0xFFD53A73),
                                //       shape: const RoundedRectangleBorder(
                                //         borderRadius:
                                //             BorderRadius.all(Radius.circular(5)),
                                //         side:
                                //             BorderSide(color: Color(0xFFD53A73)),
                                //       ),
                                //       child: Container(
                                //         child: InkWell(
                                //           onTap: () {
                                //             FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                //                 'dashboardSn_travel_essentials_icon',
                                //                 'DashboardScreen',
                                //                 'DashboardScreen travel essentials icon Click');
                                //             FirebaseAnalyticsGA4()
                                //                 .setCurrentScreen("FAQScreen",
                                //                     "DashboardScreen");
                                //             Navigator.push(
                                //               context,
                                //               MaterialPageRoute(
                                //                   builder: (context) =>
                                //                       FAQScreen()),
                                //             );
                                //           },
                                //           child: Center(
                                //             child: Column(
                                //               mainAxisAlignment:
                                //                   MainAxisAlignment.center,
                                //               children: [
                                //                 Image.asset(
                                //                   AppAssetsConstants
                                //                       .travel_essential,
                                //                   height: 40,
                                //                   width: 40,
                                //                 ),
                                //                 Padding(
                                //                   padding: const EdgeInsets.only(
                                //                       left: 2,
                                //                       right: 2,
                                //                       bottom: 2,
                                //                       top: 8),
                                //                   child: Center(
                                //                     child: Text(
                                //                       "Travel Essentials",
                                //                       textAlign:
                                //                           TextAlign.justify,
                                //                       style: TextStyle(
                                //                           fontSize: 10,
                                //                           fontFamily: 'segoe-ui',
                                //                           fontWeight:
                                //                               FontWeight.w400,
                                //                           color: AppColors
                                //                               .btnTextColor),
                                //                     ),
                                //                   ),
                                //                 )
                                //               ],
                                //             ),
                                //           ),
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                SizedBox(
                                  height: SizeConfig.heightMultiplier * 14.1,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 2, right: 2, bottom: 2, top: 2),
                                    child: Card(
                                      color: const Color(0xFFC5821E),
                                      shape: const RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.all(Radius.circular(5)),
                                        side:
                                            BorderSide(color: Color(0xFFC5821E)),
                                      ),
                                      child: Container(
                                        child: InkWell(
                                          onTap: () {
                                            FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                                'dashboardSn_nearme_icon_click',
                                                'DashboardScreen',
                                                'DashboardScreen Near Me icon Click');
        
                                            nearMeLocationsAPIClicked();
                                          },
                                          child: Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  AppAssetsConstants.near_me_dash,
                                                  height: 60,
                                                  width: 60,
                                                  fit: BoxFit.fill,
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: 2,
                                                      right: 2,
                                                      bottom: 2,
                                                      top: 15),
                                                  child: Center(
                                                    child: Text(
                                                      "Near Me (Map Trail)",
                                                      textAlign:
                                                          TextAlign.justify,
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          fontFamily: 'segoe-ui',
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: AppColors
                                                              .btnTextColor),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ))
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 29,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Container(
                            height: 240,
                            padding: const EdgeInsets.only(bottom: 5, right: 2),
                            child: Card(
                                color: Colors.white,
                                shape: const RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5)),
                                  side: BorderSide(color: Color(0xFFC5821E)),
                                ),
                                child: InkWell(
                                    onTap: () {
                                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                          'dashboardSn_image_click',
                                          'DashboardScreen',
                                          'DashboardScreen ${_currentEventListList[0].image} link Click');
                                      pdfViewerKey.currentState
                                          ?.openBookmarkView();
                                      // print(_currentEventListList[0].pdf);
                                      _launchURL_Event(
                                          _currentEventListList[0].pdf);
        
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute<dynamic>(
                                      //     builder: (_) => SfPdfViewer.network(
                                      //       _currentEventListList != null &&
                                      //           _currentEventListList.length > 0
                                      //           ? _currentEventListList[0].pdf
                                      //           : 'https://democheck.in/kolhapur_tourism/uploads/image_slider/krutadnyata_parv_event_schedule_18_4_2022.pdf',
                                      //       key: _pdfViewerKey,
                                      //     ),
                                      //   ),
                                      // );
                                    },
                                    // child: Image.network(
                                    //   _currentEventListList != null &&
                                    //           _currentEventListList.length > 0
                                    //       ? 'https://democheck.in/kolhapur_tourism/uploads/image_slider/krutadnyataParv.jpeg'
                                    //       // ? _currentEventListList[0].image
                                    //       : "https://www.google.com/search?q=krutadnyata+event+kolhapur+2022+images+jpeg&rlz=1C5CHFA_enIN1000IN1000&sxsrf=ALiCzsYAxkbPMnHHRHzjOODTQubfxI1ygQ:1651657848688&source=lnms&tbm=isch&sa=X&ved=2ahUKEwi-7PH6yMX3AhVOCN4KHWCkCFcQ_AUoAXoECAEQAw&biw=1677&bih=869&dpr=1#imgrc=By77VCEMsf5tiM",
                                    //   fit: BoxFit.cover,
                                    // ),
                                    child: CachedNetworkImage(
                                      imageUrl: _currentEventListList.isNotEmpty
                                          ? _currentEventListList[0].image
                                          : 'https://credaikolhapur.org/citydata/eventBanner/18/1.jpeg',
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) => const Center(
                                          child: CircularProgressIndicator()),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(15),
                                          image: const DecorationImage(
                                              image: AssetImage(
                                                  'https://credaikolhapur.org/citydata/eventBanner/18/1.jpeg'),
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                                    ))),
                          ),
                        ),
                        // Expanded(
                        //   flex: 1,
                        //   child: Padding(
                        //     padding: const EdgeInsets.only(
                        //         left: 2, right: 2, bottom: 2, top: 2),
                        //     child: Card(
                        //       color: Color(0xFFC5821E),
                        //       shape: RoundedRectangleBorder(
                        //         borderRadius:
                        //             const BorderRadius.all(Radius.circular(5)),
                        //         side: BorderSide(color: Color(0xFFC5821E)),
                        //       ),
                        //       child: Container(
                        //         child: InkWell(
                        //           onTap: () {
                        //             FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        //                 'dashboardSn_nearme_icon_click',
                        //                 'DashboardScreen',
                        //                 'DashboardScreen Near Me icon Click');
                        //             // getDirection('https://maps.google.com/maps?daddr=${16.704987},${74.243256}');
                        //             // getDirection(
                        //             //     'https://maps.google.com/maps?daddr=${16.704987},${74.243256}');
                        //             // if (Platform.isIOS) {
                        //             // _callIOSMap();
                        //             // Navigator.push(
                        //             //   context,
                        //             //   MaterialPageRoute(
                        //             //       builder: (context) => CommingSoon()),
                        //             // );
                        //             // Navigator.push(
                        //             //   context,
                        //             //   MaterialPageRoute(
                        //             //       builder: (context) => CommingSoon(
                        //             //           dataArray: _nearMeLocationsList)),
                        //             // );
                        //             // _getLocation();
                        //             nearMeLocationsAPIClicked();
                        //             // } else if (Platform.isAndroid) {
                        //             //   FirebaseAnalyticsGA4().setCurrentScreen(
                        //             //       "GMapScreen", "DashboardScreen");
                        //             //   Navigator.push(
                        //             //     context,
                        //             //     MaterialPageRoute(
                        //             //         builder: (context) => GMapScreen()),
                        //             //   );
                        //             // }
                        //           },
                        //           child: Center(
                        //             child: Column(
                        //               mainAxisAlignment: MainAxisAlignment.center,
                        //               children: [
                        //                 Image.asset(
                        //                   AppAssetsConstants.near_me_dash,
                        //                   height: 60,
                        //                   width: 60,
                        //                   fit: BoxFit.fill,
                        //                 ),
                        //                 Padding(
                        //                   padding: const EdgeInsets.only(
                        //                       left: 2,
                        //                       right: 2,
                        //                       bottom: 2,
                        //                       top: 15),
                        //                   child: Center(
                        //                     child: Text(
                        //                       "Near Me (Map Trail)",
                        //                       textAlign: TextAlign.justify,
                        //                       style: TextStyle(
                        //                           fontSize: 10,
                        //                           fontFamily: 'segoe-ui',
                        //                           fontWeight: FontWeight.w400,
                        //                           color: AppColors.btnTextColor),
                        //                     ),
                        //                   ),
                        //                 )
                        //               ],
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            height: 240,
                            padding: const EdgeInsets.only(bottom: 5, right: 2),
                            child: Card(
                                color: Colors.white,
                                shape: const RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5)),
                                  side: BorderSide(color: Color(0xFFC5821E)),
                                ),
                                child: InkWell(
                                    onTap: () async {
                                      FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                          'dashboardSn_image_click',
                                          'DashboardScreen',
                                          'DashboardScreen ${_currentEventListList[0].image} link Click');
                                      // final file = File(
                                      //     'assets/pdf/Padbhramanti Marg L.Scape.pdf');
                                      print("G1");
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (BuildContext context) =>
                                              const PDFShowScreen(),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.amber,
                                        borderRadius: BorderRadius.circular(5),
                                        image: DecorationImage(
                                            image: AssetImage(
                                                AppAssetsConstants.track),
                                            fit: BoxFit.cover),
                                      ),
                                      // child: Center(
                                      //   child: CrdPlanTrip(
                                      //     logo: AppAssetsConstants.trackingIocn,
                                      //     title: 'Trekking routes',
                                      //     color: '0xFFFFA41D',
                                      //     screenName: 'home',
                                      //   ),
                                      // ),
                                    ))),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 14.1,
                  // width: SizeConfig.widthMultiplier*80,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Center(
                                    child: CrdPlanTrip(
                                      logo: AppAssetsConstants.wether,
                                      title: 'Weather & Climate',
                                      color: '0xFF41C626',
                                      screenName: 'home',
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Center(
                                      child: CrdPlanTrip(
                                    logo: AppAssetsConstants.travel_agent,
                                    title: 'Travel Agents',
                                    color: '0xFF5381EE',
                                    screenName: 'home',
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 14.1,
                  // width: SizeConfig.widthMultiplier*80,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Center(
                                    child: CrdPlanTrip(
                                      logo: AppAssetsConstants.waytotravel,
                                      title: 'Ways To Travel',
                                      color: '0xFFA831CD',
                                      screenName: 'home',
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Center(
                                    child: CrdPlanTrip(
                                      logo: AppAssetsConstants.support,
                                      title: 'Help & Support',
                                      color: '0xFFD53A73',
                                      screenName: 'home',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 14.1,
                  // width: SizeConfig.widthMultiplier*80,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Center(
                                    child: CrdPlanTrip(
                                      logo: AppAssetsConstants.stay,
                                      title: 'Stay at Kolhapur',
                                      color: '0xFFFFA41D',
                                      screenName: 'home',
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Center(
                                    child: CrdPlanTrip(
                                      logo: AppAssetsConstants.instagram,
                                      title: 'Instagram',
                                      color: '0xFFF15657',
                                      screenName: 'home',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier * 14.1,
                  // width: SizeConfig.widthMultiplier*80,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 0, 5, 5),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 2, right: 2, bottom: 2, top: 2),
                                  child: Card(
                                    color: const Color.fromARGB(255, 22, 89, 230),
                                    shape: const RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5)),
                                      side: BorderSide(
                                        color: Color.fromARGB(255, 22, 89, 230),
                                      ),
                                    ),
                                    child: Container(
                                      child: InkWell(
                                        onTap: () {
                                          FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                              'dashboardSn_facebook_icon_click',
                                              'DashboardScreen',
                                              'DashboardScreen facebook icon Click');
                                          pdfViewerKey.currentState
                                              ?.openBookmarkView();
                                          _launchURL_Facebook();
                                        },
                                        child: Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                AppAssetsConstants.Facebook,
                                                height: 40,
                                                width: 40,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 2,
                                                    right: 2,
                                                    bottom: 2,
                                                    top: 10),
                                                child: Center(
                                                  child: Text(
                                                    "Facebook",
                                                    textAlign: TextAlign.justify,
                                                    style: TextStyle(
                                                        fontSize: 10,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: AppColors
                                                            .btnTextColor),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier * 14,
                                width: SizeConfig.widthMultiplier * 48,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 5, right: 2, bottom: 2, top: 2),
                                  child: Card(
                                    color:
                                        const Color.fromARGB(255, 64, 147, 228),
                                    shape: const RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5)),
                                      side: BorderSide(color: Color(0xFF5381EE)),
                                    ),
                                    child: Container(
                                      child: InkWell(
                                        onTap: () {
                                          FirebaseAnalyticsGA4().sendAnalyticsEvent(
                                              'dashboardSn_twitter_icon_click',
                                              'DashboardScreen',
                                              'DashboardScreen twitter icon Click');
                                          pdfViewerKey.currentState
                                              ?.openBookmarkView();
                                          _launchURL_Twitter();
                                        },
                                        child: Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                AppAssetsConstants.Twitter,
                                                height: 40,
                                                width: 40,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 2,
                                                    right: 2,
                                                    bottom: 2,
                                                    top: 10),
                                                child: Center(
                                                  child: Text(
                                                    "Twitter",
                                                    textAlign: TextAlign.justify,
                                                    style: TextStyle(
                                                        fontSize: 10,
                                                        fontFamily: 'segoe-ui',
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: AppColors
                                                            .btnTextColor),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  color: AppColors.btnPinkColor,
                  height: 4.0,
                ),
              ]),
            ),
          ),
          bottomNavigationBar: Container(
            padding: Platform.isAndroid ? EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom > 0
                          ? MediaQuery.of(context).viewInsets.bottom
                          : MediaQuery.of(context).padding.bottom > 0
                              ? MediaQuery.of(context).padding.bottom
                              : 10,
                    ) :const EdgeInsets.only(bottom: 5),
            decoration: const BoxDecoration(
              color: Color(0xFFFFFFFF),
              borderRadius: BorderRadius.zero,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: (() {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'bottom_bar_first_item_click',
                        'DashboardScreen',
                        'DashboardScreen bottom bar ways to discover kolhapur icon Click');
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("DaysPlanNewScreen", "DashboardScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => const DaysPlanNew(),
                      ),
                    );
                  }),
                  child: SizedBox(
                    height: SizeConfig.heightMultiplier * 5,
                    width: SizeConfig.widthMultiplier * 35,
                    child: Image.asset(AppAssetsConstants.bottom_nav_bar),
                  ),
                ),
                const SizedBox(
                  width: 34.6,
                ),
                InkWell(
                  onTap: () {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'bottom_bar_home_item_click',
                        'DashboardScreen',
                        'DashboardScreen bottom bar home icon Click');
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("DashboardScreen", "DashboardScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => const Dashboard(),
                      ),
                    );
                  },
                  child: SizedBox(
                    height: SizeConfig.heightMultiplier * 5,
                    width: SizeConfig.widthMultiplier * 7,
                    child: Image.asset(AppAssetsConstants.home_icon),
                  ),
                ),
                const SizedBox(
                  width: 32,
                ),
                InkWell(
                  onTap: () {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'bottom_bar_logo_icon_click',
                        'DashboardScreen',
                        'DashboardScreen bottom bar destination kolhapur icon Click');
                    FirebaseAnalyticsGA4().setCurrentScreen(
                        "KolhapurDarshanScreen", "DashboardScreen");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const KolhapurDarshan(),
                      ),
                    );
                  },
                  child: SizedBox(
                    height: SizeConfig.heightMultiplier * 5,
                    width: SizeConfig.widthMultiplier * 35,
                    child: Image.asset(AppAssetsConstants.KTLogo),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
// ),
    );
  }

  _launchURL_Event(String urlStr) async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4().setCurrentScreen("SfPdfViewer", "DashboardScreen");
      // Navigator.push(
      //   context,
      //   MaterialPageRoute<dynamic>(
      //     builder: (_) => SfPdfViewer.network(urlStr),
      //   ),
      // );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PDFScreen(path: urlStr),
        ),
      );
    } else {
      // const url =
      //     'https://democheck.in/kolhapur_tourism/uploads/image_slider/krutadnyata_parv_event_schedule_18_4_2022.pdf';
      // const url =
      //     '$base_url_main/uploads/image_slider/krutadnyata_parv_event_schedule_18_4_2022.pdf';
      if (await canLaunch(urlStr)) {
        await launch(urlStr);
      } else {
        throw 'Could not launch $urlStr';
      }
    }
  }

  _launchURL_Twitter() async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("TwitterWebView", "DashboardScreen");

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => TwitterWebView(
                title: 'Twitter',
                url:
                    'https://twitter.com/destinationkop?s=11&t=i-B0MPieF5Q8jAYJMrZ9XQ')),
      );
    } else {
      const url =
          'https://twitter.com/destinationkop?s=11&t=i-B0MPieF5Q8jAYJMrZ9XQ';
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'Could not launch $url';
      }
    }
  }

  _launchURL_Facebook() async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("FacebbokWebView", "DashboardScreen");
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //       builder: (context) => FacebbokWebView(
      //           title: 'FacebbokWebView',
      //           url: 'https://www.facebook.com/destinationKOP/')),
      // );
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FacebbokWebView(
                title: 'Facebook',
                // url: 'https://www.facebook.com/destinationKOP')),
                url:
                    'https://m.facebook.com/destinationKOP?wtsid=rdr_0FElcA0G92YuHF5j0')),
      );
    } else {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("FacebbokWebView", "DashboardScreen");
      const url = 'https://www.facebook.com/destinationKOP/';
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'Could not launch $url';
      }
    }
  }

  _launchURL_Language_Translator() async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("LanguageTranslator", "DashboardScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LanguageTranslator(title: '', url: '')),
      );
    } else {
      FirebaseAnalyticsGA4()
          .setCurrentScreen("LanguageTranslatorIOS", "DashboardScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LanguageTranslatorIOS(title: '', url: '')),
      );
    }
  }

  // JavascriptChannel _toasterJavascriptChannel(BuildContext context) {
  //   return JavascriptChannel(
  //       name: 'Toaster',
  //       onMessageReceived: (JavascriptMessage message) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text(message.message)),
  //         );
  //       });
  // }

  goToPrevious() {
    _controller.previousPage(
        duration: const Duration(milliseconds: 300), curve: Curves.ease);
  }

  goToNext() {
    _controller.nextPage(
        duration: const Duration(milliseconds: 300), curve: Curves.decelerate);
  }

  // Widget createGridItemIcon(int position) {
  //   IconData icondata;
  //   var textData = "Our Leadership";

  //   switch (position) {
  //     case 0:
  //       icondata = FontAwesomeIcons.handsHelping;
  //       textData = "Student Affairs Department";
  //       break;
  //     case 1:
  //       icondata = FontAwesomeIcons.stethoscope;
  //       textData = "Symbiosis Centre of Health Care";
  //       break;
  //   }

  //   return Builder(builder: (context) {
  //     return Padding(
  //       padding: const EdgeInsets.only(left: 2, right: 2, bottom: 2, top: 2),
  //       child: Card(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: const BorderRadius.all(Radius.circular(5)),
  //           side: BorderSide(color: AppColors.btnTextColor),
  //         ),
  //         child: Container(
  //           height: ScreenUtil.defaultSize.height,
  //           foregroundDecoration: RotatedCornerDecoration(
  //             color: AppColors.btnTextColor,
  //             geometry: BadgeGeometry(
  //                 width: ScreenUtil.defaultSize.width,
  //                 height: ScreenUtil.defaultSize.height,
  //                 alignment: BadgeAlignment.bottomRight),
  //             textSpan: const TextSpan(text: '', style: TextStyle(fontSize: 12)),
  //             labelInsets: const LabelInsets(baselineShift: 3, start: 1),
  //           ),
  //           child: InkWell(
  //             onTap: () {
  //               switch (position) {
  //                 case 0:
  //                   {}
  //                   break;
  //                 case 1:
  //                   {}
  //                   break;
  //               }
  //             },
  //             child: Center(
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Icon(
  //                     icondata,
  //                     size: ScreenUtil.defaultSize.height,
  //                     color: AppColors.btnTextColor,
  //                   ),
  //                   Padding(
  //                     padding: const EdgeInsets.all(2.0),
  //                     child: Center(
  //                       child: Text(
  //                         textData,
  //                         textAlign: TextAlign.center,
  //                       ),
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   });
  // }

  // Widget createGridItemImage(int position) {
  //   AssetImage imageData;
  //   var textData = "Our Leadership";
  //   switch (position) {
  //     case 0:
  //       imageData = const AssetImage('assets/images/ic_usb_logo.png');
  //       textData = "Department of Sports Recreation and Wellness";
  //       break;
  //     case 1:
  //       imageData = const AssetImage('assets/images/ic_sce_logo.png');
  //       textData = "Symbiosis Centre for Emotional Wellbeing";
  //       break;
  //   }

  //   return Builder(builder: (context) {
  //     return Padding(
  //       padding: const EdgeInsets.only(left: 2, right: 2, bottom: 2, top: 2),
  //       child: Card(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: const BorderRadius.all(Radius.circular(5)),
  //           side: BorderSide(color: AppColors.btnTextColor),
  //         ),
  //         child: Container(
  //           foregroundDecoration: RotatedCornerDecoration(
  //             color: AppColors.btnTextColor,
  //             geometry: BadgeGeometry(
  //                 width: ScreenUtil.defaultSize.width,
  //                 height: ScreenUtil.defaultSize.height,
  //                 alignment: BadgeAlignment.bottomRight),
  //             labelInsets: const LabelInsets(baselineShift: 1, start: 1),
  //           ),
  //           child: InkWell(
  //             onTap: () {
  //               switch (position) {
  //                 case 0:
  //                   {}
  //                   break;
  //                 case 1:
  //                   {}
  //                   break;
  //                 case 2:
  //                   {
  //                     // Navigator.push(
  //                     //     context, SlideRightRoute(page: ScewDashboard()));
  //                   }
  //                   break;
  //               }
  //             },
  //             child: Center(
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Image(
  //                     image: imageData,
  //                     width: ScreenUtil.defaultSize.width,
  //                     height: ScreenUtil.defaultSize.height,
  //                     fit: BoxFit.fill,
  //                     color: AppColors.btnTextColor,
  //                   ),
  //                   Padding(
  //                     padding: const EdgeInsets.all(2.0),
  //                     child: Align(
  //                       alignment: Alignment.bottomCenter,
  //                       child: Text(
  //                         textData,
  //                         textAlign: TextAlign.center,
  //                       ),
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   });
  // }

  // Widget createGridItemIcon1(int position) {
  //   IconData icondata;
  //   var textData = "Our Leadership";

  //   switch (position) {
  //     case 0:
  //       icondata = FontAwesomeIcons.hospitalSymbol;
  //       textData = "Symbiosis University Hospital and Research Centre";
  //       break;
  //   }

  //   return Builder(builder: (context) {
  //     return Padding(
  //       padding: const EdgeInsets.only(left: 2, right: 2, bottom: 2, top: 2),
  //       child: Card(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: const BorderRadius.all(Radius.circular(5)),
  //           side: BorderSide(color: AppColors.btnTextColor),
  //         ),
  //         child: Container(
  //           height: ScreenUtil.defaultSize.height,
  //           foregroundDecoration: RotatedCornerDecoration(
  //             color: AppColors.btnTextColor,
  //             geometry: BadgeGeometry(
  //                 width: ScreenUtil.defaultSize.width,
  //                 height: ScreenUtil.defaultSize.height,
  //                 alignment: BadgeAlignment.bottomRight),
  //             textSpan: const TextSpan(text: '', style: TextStyle(fontSize: 12)),
  //             labelInsets: const LabelInsets(baselineShift: 3, start: 1),
  //           ),
  //           child: InkWell(
  //             onTap: () {
  //               switch (position) {
  //                 case 0:
  //                   {}
  //                   break;
  //                 // case 1:
  //                 //   {
  //                 //     Navigator.push(
  //                 //         context, SlideRightRoute(page: SchcDashboard()));
  //                 //   }
  //                 //   break;
  //               }
  //             },
  //             child: Center(
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Icon(
  //                     icondata,
  //                     size: ScreenUtil.defaultSize.width,
  //                     color: AppColors.btnTextColor,
  //                   ),
  //                   Padding(
  //                     padding: const EdgeInsets.all(2.0),
  //                     child: Center(
  //                       child: Text(
  //                         textData,
  //                         textAlign: TextAlign.center,
  //                       ),
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   });
  // }

  void openScreen() {
    if (isLogin) {
      // Navigator.push(context, SlideRightRoute(page: StepCounter()));
    } else {
      // Navigator.push(context, SlideRightRoute(page: Login()));
    }
  }

  void showIOSPopup() {
    if (isIOSFirstTime) {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return StatefulBuilder(builder: (context, setState) {
              return AlertDialog(
                contentPadding: const EdgeInsets.all(0),
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20))),
                content: Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20))),
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Container(
                          decoration: BoxDecoration(
                              color: AppColors.btnTextColor,
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20))),
                          padding: const EdgeInsets.all(15),
                          child: const Text(
                            stepCountTitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                                color: Colors.white),
                          )),
                      Container(
                        padding: const EdgeInsets.only(top: 30, bottom: 20),
                        margin: const EdgeInsets.only(left: 20, right: 20),
                        child: const Text(
                          "stepMessage",
                          textAlign: TextAlign.justify,
                        ),
                      ),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Container(
                              padding:
                                  const EdgeInsets.only(left: 25, right: 25),
                              decoration: const BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20))),
                              child:

                                  //  RaisedButton(
                                  //   color: Colors.green,
                                  //   textColor: Colors.white,
                                  //   shape: RoundedRectangleBorder(
                                  //       borderRadius:
                                  //           BorderRadius.circular(20.0)),
                                  //   child: Text('Ok'),
                                  //   onPressed: () {
                                  //     setState(() {
                                  //       Navigator.pop(context);
                                  //       syncIOS();
                                  //       openScreen();
                                  //     });
                                  //   },
                                  // )

                                  TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(20.0)),
                                ),
                                onPressed: () {
                                  setState(() {
                                    Navigator.pop(context);
                                    syncIOS();
                                    openScreen();
                                  });
                                },
                                child: const Text(
                                  'Ok',
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            });
          });
    } else {
      openScreen();
    }
  }

  void syncIOS() async {
    final SharedPreferences prefs = await _prefs;
    prefs.setBool(
      SP_IOS_FIRST_TIME,
      false,
    );
    isIOSFirstTime = ((prefs.getBool(SP_IOS_FIRST_TIME) != null)
        ? prefs.getBool(SP_IOS_FIRST_TIME)
        : true)!;
  }

  Future _getDashBoardData() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        showLoader(context);
        _networkUtil.get(Uri.parse(dashboardSlider)).then((res) {
          dashboardDetailsCallBack = AppointmentCallBack.fromJson(res);
          if (dashboardDetailsCallBack.result != null) {
            setState(() {
              Navigator.pop(context);
              _appointmentlistdata = dashboardDetailsCallBack.appointment_list;
            });
          } else {
            Navigator.pop(context);
            print("False -----111--> ");
          }
        });
      } catch (ex) {
        print("Error $ex");
        Navigator.pop(context);
      }
    } else {
      print("False -----111-->f ");
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  Future getCurrentEventAPIClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        // var map = new Map<String, dynamic>();

        print(' API Url:----> $current_event');
        showLoader(context);
        _networkUtil.get(Uri.parse(current_event)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            CurrentEventsCallBackModel currentEventListApiCallBack =
                CurrentEventsCallBackModel.fromJson(res);
            if (currentEventListApiCallBack.result != null) {
              if (currentEventListApiCallBack.result == AppConstants.success) {
                print("G1---->${currentEventListApiCallBack.data[0].image}");
                Navigator.pop(context);
                setState(() {
                  _currentEventListList = currentEventListApiCallBack.data;
                });
              } else {
                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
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

  logOut() {
    return Padding(
      padding: const EdgeInsets.only(left: 15, top: 0, right: 15),
      child: InkWell(
        onTap: () {
          showAlert();
        },
        child: Card(
          elevation: 5,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Image.asset(AppAssetsConstants.calender,
                    width: 20, height: 20),
              ),
              const Text(
                'Log Out',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.left,
              ),
              const Expanded(child: Text('')),
              Container(
                padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
                child: const Icon(
                  Icons.arrow_right,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showAlert() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              contentPadding: const EdgeInsets.all(0),
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              content: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Container(
                        decoration: BoxDecoration(
                            //color: Color(0xFFFF0065),
                            color: AppColors.btnPinkColor,
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10))),
                        padding: const EdgeInsets.all(15),
                        child: const Text(
                          'Logout',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        )),
                    const Padding(
                      padding: EdgeInsets.only(left: 20, top: 20),
                      child: Text('Are you sure you want to logout?'),
                    ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "CANCEL",
                    style: TextStyle(
                      //color: Colors.red
                      color: AppColors.btnPinkColor,
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    UserPreferences.setUserLogin(false);
                    // btnLogOutClicked('3', _users.userSessionToken);
                    Navigator.pop(context);
                    //   Navigator.pushNamedAndRemoveUntil(context, "/login", (Route<dynamic> route) => false);
                    FirebaseAnalyticsGA4()
                        .setCurrentScreen("HomeScreen", "DashboardScreen");
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HomeScreen()));
                  },
                  child: Text(
                    "YES, LOGOUT",
                    style: TextStyle(
                      //color: Colors.red
                      color: AppColors.btnPinkColor,
                    ),
                  ),
                ),

//                 FlatButton(
//                   child: new Text(
//                     "CANCEL",
//                     style: TextStyle(
//                       //color: Colors.red
//                       color: AppColors.btnPinkColor,
//                     ),
//                   ),
//                   onPressed: () {
//                     Navigator.of(context).pop();
//                   },
//                 ),
//                 FlatButton(
//                   child: new Text(
//                     "YES, LOGOUT",
//                     style: TextStyle(
// //                        color: Colors.red
//                       color: AppColors.btnPinkColor,
//                     ),
//                   ),
//                   onPressed: () {
//                     UserPreferences.setUserLogin(false);
//                     // btnLogOutClicked('3', _users.userSessionToken);
//                     Navigator.pop(context);
//                     //   Navigator.pushNamedAndRemoveUntil(context, "/login", (Route<dynamic> route) => false);
//                     Navigator.pushReplacement(context,
//                         MaterialPageRoute(builder: (context) => HomeScreen()));
//                   },
//                 ),
              ],
            );
          });
        });
  }

  //Future nearMeLocationsAPIClicked(double lat, double long) async {
  Future nearMeLocationsAPIClicked() async {
    //print("lat long is {$lat} and {$long}");
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        var map = <String, dynamic>{};
        map["lat"] =
            _location.latitude.toString(); //"18.6002095"; //lat.toString();
        map["long"] = _location.longitude.toString();
        //"73.7633162"; //long.toString();
        map["device_id"] = _deviceId; //long.toString();
        print("locattion 1${_location.latitude}  ${_location.longitude}");
        print(' API Url:----> $map');
        print(' API Url:----> $nearme');

        showLoader(context);
        _networkUtil.post(Uri.parse(nearme), body: map).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            NearMeLocationsCallBack nearMeLocationsApiCallBack =
                NearMeLocationsCallBack.fromJson(res);
            if (nearMeLocationsApiCallBack.result != null) {
              if (nearMeLocationsApiCallBack.result == AppConstants.success) {
                setState(() async {
                  _nearMeLocationsList = nearMeLocationsApiCallBack.data;
                  List<NearMeLocations> nearMeLocationsList1 =
                      List.empty(growable: true);

                  if (_nearMeLocationsList.isNotEmpty) {
                    for (NearMeLocations model in _nearMeLocationsList) {
                      Uri url = Uri.parse(model.img_icon);
                      Uint8List dataBytes;
                      // print("G1---url--->$url");
                      var request = await http.get(url);
                      var bytes = request.bodyBytes;
                      dataBytes = bytes;
                      model.byteData = dataBytes;
                      nearMeLocationsList1.add(model);
                    }
                  }
                  Navigator.pop(context);
                  FirebaseAnalyticsGA4()
                      .setCurrentScreen("GoogleMapScreen", "DashboardScreen");
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            CommingSoon(dataArray: nearMeLocationsList1)),
                  );
                });
              } else {
                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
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

  Future<void> _getLocation() async {
    setState(() {
      _error = '';
    });
    try {
      final LocationData locationResult = await location.getLocation();
      setState(() {
        _location = locationResult;
        // nearMeLocationsAPIClicked();
        print("locattion 2${_location.latitude}  ${_location.longitude}");
      });
    } on PlatformException catch (err) {
      setState(() {
        print("error ====> ${err.details}");
        _error = err.details;
      });
    }
  }
}

extension on CarouselController {
  void previousPage({required Duration duration, required Cubic curve}) {}

  void nextPage({required Duration duration, required Curve curve}) {}
}
