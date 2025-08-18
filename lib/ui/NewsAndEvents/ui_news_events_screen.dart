import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_news_list.dart';
import 'package:kolhapur_tourism/ui/NewsAndEvents/Card_News_Events.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

class NewsEventsScreen extends StatefulWidget {
  const NewsEventsScreen({Key? key}) : super(key: key);

  @override
  _NewsEventsScreenState createState() => _NewsEventsScreenState();
}

class _NewsEventsScreenState extends State<NewsEventsScreen> {
  final NetworkUtil _networkUtil = NetworkUtil();

  List<NewsList> _NewsListList = List.empty(growable: true);
  @override
  void initState() {
    super.initState();
    getNewsListAPIClicked();
  }

  //getNewsListAPIClicked
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'News & Events',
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
        body: Stack(
          children: <Widget>[
            // Padding(
            //   padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
            //   child: ListView(
            //     children: [
            //       CardNewsEvents(
            //         image: '',
            //         title: 'Maharashtra Legislative Assembly Live abcdefg broadcast',
            //         subTitle: 'Budget Session, March 22, Mumbai',
            //       ),
            //
            //
            //
            //     ],
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: _NewsListList.isNotEmpty
                  ? ListView(
                      primary: false,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      scrollDirection: Axis.vertical,
                      children: _NewsListList.map((model) {
                        return CardNewsEvents(
                          image: model.image != null
                              ? model.path + "/" + model.image
                              : "",
                          title: model.title ?? '',
                          subTitle: model.sub_title ?? '',
                          description: model.description ?? '',
                        );
                      }).toList())
                  : showNoDataText(),
            ),
          ],
        ),
      ),
    );
  }

  Future getNewsListAPIClicked() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        // var map = new Map<String, dynamic>();
        // map["language_id"] = "1" ;

        print(' API Url:----> $news_events');
        showLoader(context);
        _networkUtil.get(Uri.parse(news_events)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            NewsListCallBack newsListApiCallBack =
                NewsListCallBack.fromJson(res);
            if (newsListApiCallBack.result != null) {
              if (newsListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _NewsListList = newsListApiCallBack.data;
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
