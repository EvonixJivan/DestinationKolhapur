import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/TravelAgent/Card_Travel_Agent.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

import '../../util/app_util_config.dart';
import '../../util/network_util.dart';

class TravelAgentScreen extends StatefulWidget {
  const TravelAgentScreen({Key? key}) : super(key: key);

  @override
  _TravelAgentScreenState createState() => _TravelAgentScreenState();
}

class _TravelAgentScreenState extends State<TravelAgentScreen> {
  TextEditingController editingController = TextEditingController();
  final NetworkUtil _networkUtil = NetworkUtil();
  List<AgentList> agentList = List.empty(growable: true);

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
            'Travel Agent',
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
                    return CardTravelAgent(
                      Name: agentList[index].name,
                      CName: agentList[index].company_name,
                      image: agentList[index].path + '/' + agentList[index].photo,
                      contact: agentList[index].contact_no,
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
        _networkUtil.get(Uri.parse(travel_agents)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            AgentListCallBack ClassApiCallBack =
                AgentListCallBack.fromJson(res);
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

class AgentListCallBack {
  String? success;

  List<AgentList> data = List.empty(growable: true);

  AgentListCallBack(this.success, this.data);

  AgentListCallBack.fromJson(Map<String, dynamic> json) {
    success = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => AgentList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = success;
    data['data'] = this.data;
    return data;
  }
}

class AgentList {
  var id;
  var name;
  var contact_no;
  var company_name;
  var status;
  var photo;
  var path;

  AgentList(
    this.id,
    this.name,
    this.contact_no,
    this.company_name,
    this.status,
    this.photo,
    this.path,
  );

  AgentList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    path = json['path'];
    photo = json['photo'];
    name = json['name'];
    contact_no = json['contact_no'];
    company_name = json['company_name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['path'] = path;
    data['photo'] = photo;
    data['contact_no'] = contact_no;
    data['company_name'] = company_name;
    data['status'] = status;
    return data;
  }
}
