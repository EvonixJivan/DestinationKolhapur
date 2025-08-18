import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_home_chef.dart';
import 'package:kolhapur_tourism/ui/food_experience/card_gourmet_food.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

class GourmetFood extends StatefulWidget {
  const GourmetFood({Key? key}) : super(key: key);

  @override
  _GourmetFoodState createState() => _GourmetFoodState();
}

class _GourmetFoodState extends State<GourmetFood> {
  final NetworkUtil _networkUtils = NetworkUtil();
  List<HomeChefList> _homeChefList = List.empty(growable: true);

  @override
  void initState() {
    homeChefAPIClicked();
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
            'Gourmet Food',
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
            child: Column(
              children: [
                Stack(alignment: Alignment.bottomCenter, children: <Widget>[
                  Image.asset(
                    AppAssetsConstants.Gourmet_Food1,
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
                                text: 'Gourmet Food',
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
                  padding: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                  child: Row(
                    children: [
                      Text(
                        'List of Home Chefs',
                        style: TextStyle(
                          color: AppColors.txtSubTextColor,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 15, 15, 0),
                        child: _homeChefList.isNotEmpty
                            ? ListView(
                                primary: false,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                children: _homeChefList.map((model) {
                                  return CardGourmetFood(
                                    name: model.name ?? "Kranti Namdev Patil",
                                    address: model.address ?? 'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
                                    image: AppAssetsConstants.pepoleIcon,
                                    phoneNo: model.contact_no ?? 'Phone Number: +91 8308368614',
                                    items: model.items_list ?? 'List of Items: Moong Papad, Mango Pickle, Home-made Masala and much more..',
                                  );
                                }).toList())
                            : showNoDataText(),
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

  Future homeChefAPIClicked() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        //
        // map[""] = '';

        // print(map);
        print(' API Url:----> $home_chefs');
        showLoader(context);
        _networkUtils.get(Uri.parse(home_chefs)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            HomeChefCallBack waysToTravelListApiCallBack =
                HomeChefCallBack.fromJson(res);
            if (waysToTravelListApiCallBack.result != null) {
              if (waysToTravelListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _homeChefList = waysToTravelListApiCallBack.data;
                  print('_homeChefList[0].title ------->');
                  print(_homeChefList[0].name.toString());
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
