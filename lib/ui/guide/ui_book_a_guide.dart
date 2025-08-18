import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/model/model_book_a_guide_list.dart';
import 'package:kolhapur_tourism/model/model_selected_languages.dart';
import 'package:kolhapur_tourism/ui/guide/ui_book_guide_details.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/loader.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class BookAGuideScreen extends StatefulWidget {
  const BookAGuideScreen({Key? key}) : super(key: key);

  @override
  _BookAGuideScreenState createState() => _BookAGuideScreenState();
}

class _BookAGuideScreenState extends State<BookAGuideScreen> {
  var dropdownValuelanguage;
  int checkedIndex = -1;
  Color _dynamicTextColor = Colors.red;
  var selectedCardValue;

  final NetworkUtil _networkUtils = NetworkUtil();
  List<BookAGuideList> _bookAGuideList = List.empty(growable: true);
  List<SelectedLanguagesList> _selectedLanguageList =
      List.empty(growable: true);
  @override
  void initState() {
    getLanguagesAPIClicked();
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
          backgroundColor: AppColors.btnTextColor,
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
                Row(
                  children: [
                    Text(
                      'Select Language',
                      style: TextStyle(
                        color: AppColors.txtSubTextColor,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  child: Container(
                    margin: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier * 2,
                    ),
                    height: 55,
                    child: FormField<String>(
                      builder: (FormFieldState<String> state) {
                        return InputDecorator(
                          decoration: InputDecoration(
                            border: const UnderlineInputBorder(),
                            hintStyle: TextStyle(color: AppColors.btnPinkColor),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              hint: const Text("Language",
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 14)),
                              dropdownColor: AppColors.appBarColor,
                              iconEnabledColor: AppColors.btnPinkColor,
                              value: dropdownValuelanguage,
                              isDense: true,
                              onChanged: (newValue) {
                                setState(() {
                                  dropdownValuelanguage = newValue;
                                  _bookAGuideList.clear();
      
                                  print(
                                      "Selected language Id is ======> ($dropdownValuelanguage)");
                                });
                              },
                              items: _selectedLanguageList.map((model) {
                                return DropdownMenuItem(
                                  value: model.id.toString(),
                                  child: Text(
                                    model.name.toString(),
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.black),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  width: 350,
                  height: 40,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(25.0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 4,
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        )
                      ]),
                  child: TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: AppColors.btnPinkColor,
                        padding: const EdgeInsets.symmetric(horizontal: 100),
                        shape: RoundedRectangleBorder(
                            side: BorderSide(color: AppColors.btnPinkColor),
                            borderRadius: BorderRadius.circular(5.0))),
                    onPressed: () {
                      if (dropdownValuelanguage == null) {
                        showToast("Please select language first");
                      } else {
                        bookAGuideAPIClicked();
                      }
                    },
                    child: Row(
                      children: [
                        Text(
                          'BOOK',
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: AppColors.btnTextColor),
                        ),
                        Text(
                          ' YOUR',
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: AppColors.btnTextColor),
                        ),
                        Text(
                          ' GUIDE',
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: AppColors.btnTextColor),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    _bookAGuideList.isNotEmpty
                        ? Text(
                            'List of Guides',
                            style: TextStyle(
                              color: AppColors.txtSubTextColor,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          )
                        : const Text(''),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 14,
                      crossAxisCount: 2,
                      childAspectRatio: 3,
                    ),
                    itemCount: _bookAGuideList.length,
                    itemBuilder: (context, index) {
                      bool checked = index == checkedIndex;
                      return Card(
                        elevation: 10,
                        color:
                            checked ? Colors.blueAccent.shade100 : Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(4.0),
                          ),
                        ),
                        child: InkWell(
                          onTap: () {
                            _dynamicTextColor = Colors.black;
                            selectedCardValue = _bookAGuideList[index].id;
      
                            setState(() {
                              checkedIndex = index;
                              FirebaseAnalyticsGA4().setCurrentScreen(
                                  "BookGuideDetailsScreen", "BookAGuideScreen");
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) =>
                                      BookGuideDetails(
                                    objGuideList: _bookAGuideList[index],
                                  ),
                                ),
                              );
                            });
                          },
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.black,
                                  backgroundImage: NetworkImage(
                                      // 'https://democheck.in/kolhapur_tourism/uploads/guide/dummy_pic.png'
                                      _bookAGuideList[index].path +
                                          '/' +
                                          _bookAGuideList[index].profile_pic),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        _bookAGuideList[index].name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'segoe-ui',
                                          fontWeight: FontWeight.w600,
                                          color: checked
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      _bookAGuideList[index].gender,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'segoe-ui',
                                        //fontWeight: FontWeight.w600,
                                        color:
                                            checked ? Colors.white : Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future getLanguagesAPIClicked() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        // var map = new Map<String, dynamic>();
        // map["language_id"] = "1" ;

        print(' API Url:----> $selectedLanguages');
        showLoader(context);
        _networkUtils.get(Uri.parse(selectedLanguages)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            SelectedLanguagesCallBack selectedLanguagesListApiCallBack =
                SelectedLanguagesCallBack.fromJson(res);
            if (selectedLanguagesListApiCallBack.result != null) {
              if (selectedLanguagesListApiCallBack.result ==
                  AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _selectedLanguageList = selectedLanguagesListApiCallBack.data;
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

  Future bookAGuideAPIClicked() async {
    bool isOnline = await hasInternetConnection();
 if (isOnline) {
    
        
      try {
        var map = <String, dynamic>{};
        map["language_id"] = dropdownValuelanguage;

        print(map);
        print(' API Url:----> $guide_list');
        showLoader(context);
        _networkUtils
            .post(Uri.parse(guide_list), body: map)
            .then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            BookAGuideCallBack bookAGuideListApiCallBack =
                BookAGuideCallBack.fromJson(res);
            if (bookAGuideListApiCallBack.result != null) {
              if (bookAGuideListApiCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  _bookAGuideList = bookAGuideListApiCallBack.data;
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
