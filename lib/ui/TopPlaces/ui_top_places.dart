import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/TopPlaces/top_places_cart.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import '../../util/app_util_config.dart';
import '../../util/network_util.dart';

class TopPlaces extends StatefulWidget {
  const TopPlaces({Key? key}) : super(key: key);

  @override
  _TopPlacesState createState() => _TopPlacesState();
}

class _TopPlacesState extends State<TopPlaces> {
  var txt_email = TextEditingController();
  final NetworkUtil _networkUtil = NetworkUtil();
  List<ClassList> classList = List.empty(growable: true);

  @override
  void initState() {
    super.initState();
    getCategoryList();
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
            title: Text(
              'Tourist Locations',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: AppColors.textColor,
                  fontFamily: 'segoe-ui',
                  fontWeight: FontWeight.w400,
                  fontSize: 18),
            ),
            leading: IconButton(
              icon: const Icon(FontAwesomeIcons.chevronLeft,
                  color: Colors.black,
                  // Colors.black
                  size: 18),
              onPressed: () => Navigator.of(context).pop(),
            ),
            centerTitle: true,
            backgroundColor: AppColors.btnTextColor,
            bottom: PreferredSize(
                preferredSize: const Size.fromHeight(4.0),
                child: Container(
                  color: AppColors.btnTextColor,
                  height: 4.0,
                ))),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(alignment: Alignment.bottomCenter, children: <Widget>[
                Image.asset(
                  AppAssetsConstants.top_places,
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
                              text: 'Tourist Locations',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ),
              ]),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: MediaQuery.of(context).size.width /
                        (MediaQuery.of(context).size.height / 2.4),
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                  itemCount: classList.length,
                  itemBuilder: (context, index) {
                    // print(classList[index].path + classList[index].logo);
                    String name = classList[index].title;
                    // if (name.contains("Industrial")) {
                    //   name = 'Kolhapur Museum';
                    // } else {
                    //   name = classList[index].title;
                    // }
                    return CrdTopPlaces(
                        logo: classList[index].path + '/' + classList[index].logo,
                        title: name,
                        color: classList[index].color_code,
                        id: classList[index].id);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

  Future getCategoryList() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        print(' API Url:----> $categories');
        showLoader(context);
        _networkUtil.get(Uri.parse(categories)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            ClassListCallBack ClassApiCallBack =
                ClassListCallBack.fromJson(res);
            if (ClassApiCallBack.success != null) {
              if (ClassApiCallBack.success == "success") {
                Navigator.pop(context);
                setState(() {
                  classList = ClassApiCallBack.data;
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
