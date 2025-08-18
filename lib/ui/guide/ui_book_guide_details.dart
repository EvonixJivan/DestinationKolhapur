import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_book_a_guide_list.dart';
import 'package:kolhapur_tourism/model/model_guide_languges.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/user_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class BookGuideDetails extends StatefulWidget {
  BookAGuideList objGuideList;

  BookGuideDetails({
    Key? key,
    required this.objGuideList,
  }) : super(key: key);

  @override
  _BookGuideDetailsState createState() => _BookGuideDetailsState();
}

class _BookGuideDetailsState extends State<BookGuideDetails> {
  final NetworkUtil _networkUtils = NetworkUtil();
  late String _deviceId = "";

  List<GuideLanguagesList> _guideLanguageList = List.empty(growable: true);
  @override
  void initState() {
    UserPreferences.init();
    _deviceId = UserPreferences.getDeviceId()!;

    bookAGuideAPIClicked();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Book A Guide',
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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
            child: Column(
              children: [
                Stack(alignment: Alignment.bottomCenter, children: <Widget>[
                  Image.asset(
                    AppAssetsConstants.BookAGuideImg,
                    fit: BoxFit.cover,
                    height: 200,
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.6),
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: RichText(
                        text: const TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                                text: 'Book a Guide',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]),
                const SizedBox(
                  height: 25,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 0, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 90,
                        width: 90,
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          backgroundImage: NetworkImage(
                              // 'https://democheck.in/kolhapur_tourism/uploads/guide/dummy_pic.png'
                              widget.objGuideList.path +
                                  '/' +
                                  widget.objGuideList.profile_pic),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Text(
                            'Name : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          Text(
                            widget.objGuideList.name,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              color: AppColors.bookGuideDetailBoldText,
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
                            'Gender : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          Text(
                            widget.objGuideList.gender,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              color: AppColors.bookGuideDetailBoldText,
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
                            'Language : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          Text(
                            getLanguages(),
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              color: AppColors.bookGuideDetailBoldText,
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
                            'Contact No : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          Text(
                            widget.objGuideList.contact_no,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              color: AppColors.bookGuideDetailBoldText,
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
                            'Email Address : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          Text(
                            widget.objGuideList.email,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Address : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          SizedBox(
                            width: 240,
                            child: Text(
                              widget.objGuideList.address,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'segoe-ui',
                                color: AppColors.bookGuideDetailBoldText,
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
                            'DOB : ',
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                          Text(
                            widget.objGuideList.dob,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor: AppColors.btnPinkColor,
                            padding: const EdgeInsets.symmetric(horizontal: 100),
                            shape: RoundedRectangleBorder(
                                side: BorderSide(color: AppColors.btnPinkColor),
                                borderRadius: BorderRadius.circular(5.0))),
                        onPressed: () =>
                            launch("tel:${widget.objGuideList.contact_no}"),
                        child: Row(
                          children: [
                            Text(
                              'BOOK',
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: AppColors.btnTextColor),
                            ),
                            Text(
                              ' YOUR',
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: AppColors.btnTextColor),
                            ),
                            Text(
                              ' GUIDE',
                              style: TextStyle(
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: AppColors.btnTextColor),
                            ),
                          ],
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
        ),
      ),
    );
  }

  String getLanguages() {
    //_guideLanguageList
    List<String> language = List.empty(growable: true);
    for (var lang in _guideLanguageList) {
      language.add(lang.name);
      print(lang.name);
    }
    return language.join(", ");
  }

  Future bookAGuideAPIClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        var map = <String, dynamic>{};
        map["id"] = widget.objGuideList.id.toString();

        print(map);
        print(' API Url:----> $guide_details');
        showLoader(context);
        _networkUtils
            .post(Uri.parse(guide_details), body: map)
            .then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            GuideLanguagesCallBack guideLanguageListApiCallBack =
                GuideLanguagesCallBack.fromJson(res);
            if (guideLanguageListApiCallBack.result != null) {
              if (guideLanguageListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _guideLanguageList = guideLanguageListApiCallBack.languages;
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
}
