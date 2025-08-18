import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/emegency_services/Card_Emergency_Services.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

import '../../util/app_util_config.dart';
import '../../util/network_util.dart';

class EmergencyServices extends StatefulWidget {
  const EmergencyServices({Key? key}) : super(key: key);

  @override
  _EmergencyServicesState createState() => _EmergencyServicesState();
}

class _EmergencyServicesState extends State<EmergencyServices> {
  TextEditingController editingController = TextEditingController();
  final NetworkUtil _networkUtil = NetworkUtil();
  List<EmergencyServiceModel> agentList = List.empty(growable: true);

  @override
  void initState() {
    // TODO: implement initState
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
            'Emergency Services',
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    childAspectRatio: MediaQuery.of(context).size.width /
                        (MediaQuery.of(context).size.height / 6.5),
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                  itemCount: agentList.length,
                  itemBuilder: (context, index) {
                    return CardEmergencyServices(
                      title: agentList[index].name,
                      image: agentList[index].path + '/' + agentList[index].icon,
                      contanct_no: agentList[index].contanct_no,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future getCategoryList() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
    
        
      try {
        print(' API Url:----> "');
        showLoader(context);
        _networkUtil.get(Uri.parse(emergency_services)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            EmergencyServiceCallBack ClassApiCallBack =
                EmergencyServiceCallBack.fromJson(res);
            if (ClassApiCallBack.success != null) {
              if (ClassApiCallBack.success == "success") {
                Navigator.pop(context);
                print("classList${agentList.length}");
                setState(() {
                  agentList = ClassApiCallBack.data;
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

class EmergencyServiceCallBack {
  String? success;

  List<EmergencyServiceModel> data = List.empty(growable: true);

  EmergencyServiceCallBack(this.success, this.data);

  EmergencyServiceCallBack.fromJson(Map<String, dynamic> json) {
    success = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => EmergencyServiceModel.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = success;
    data['data'] = this.data;
    return data;
  }
}

class EmergencyServiceModel {
  var id;
  var name;
  var contanct_no;
  var status;
  var icon;
  var path;
  var email;

  EmergencyServiceModel(
    this.id,
    this.name,
    this.email,
    this.contanct_no,
    this.status,
    this.icon,
    this.path,
  );

  EmergencyServiceModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    path = json['path'] ?? '';
    icon = json['icon'] ?? '';
    name = json['name'] ?? '';
    email = json['email'] ?? '';
    contanct_no = json['contanct_no'] ?? '';
    status = json['status'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['path'] = path;
    data['icon'] = icon;
    data['contanct_no'] = contanct_no;
    data['status'] = status;
    return data;
  }
}
