/*
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../AppColor.dart';
import '../constants.dart';
import '../model/InterestModel.dart';
import 'package:http/http.dart' as http;

import 'FilterEventTypeProvider.dart';


class FilteredInterestPage extends StatefulWidget {
  @override
  FilteredInterestPageState createState() => FilteredInterestPageState();
}

class FilteredInterestPageState extends State<FilteredInterestPage> {
  InterestModel? interestModel;
  final List _selecteCategorys = [];
  String search='';
  TextEditingController searchController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    try{
      isLoading = true;
      getInterestData();
    }catch(e){

    }
  }


  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      child: isLoading
          ? Center(
        child: CircularProgressIndicator(),
      )
          :Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
            child: Column(
              children: [
                TextFormField(
                  controller:searchController,
                  decoration: InputDecoration(
                    suffixIcon: Icon(Icons.search),
                    hintText: 'Search your Interest',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (String? value){
                    print(value);
                    setState(() {
                      search = value.toString();
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: 270,
              height: 400,
              child: Expanded(
                child: ListView.builder(
                    itemCount: interestModel!.output.length,
                    itemBuilder: (BuildContext context, int index) {
                      late String position = interestModel!.output[index].aoinName;
                      if(searchController.text.isEmpty){
                        return Theme(
                          data: ThemeData(unselectedWidgetColor: AppColor.blue_prime_color),
                          child: CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.leading,
                            value: _selecteCategorys
                                .contains(interestModel!.output[index].aoiId),
                            onChanged: (bool? selected) {
                              _onCategorySelected(selected!,
                                  interestModel!.output[index].aoiId);
                            },
                            title: Text(interestModel!.output[index].aoinName,style: TextStyle(color: AppColor.black_color,fontSize: 16,fontFamily: 'Century Gothic'),),
                          ),
                        );
                      }else if(position.toLowerCase().contains(searchController.text.toLowerCase())){
                        return CheckboxListTile(
                          controlAffinity: ListTileControlAffinity.leading,
                          value: _selecteCategorys
                              .contains(interestModel!.output[index].aoiId),
                          onChanged: (bool? selected) {
                            _onCategorySelected(selected!,
                                interestModel!.output[index].aoiId);
                          },
                          title: Text(interestModel!.output[index].aoinName,style: TextStyle(color: AppColor.black_color,fontSize: 16,fontFamily: 'Century Gothic'),),
                        );
                      } else{
                        return Container();
                      }
                    }),
              ),
            ),
          ),

        ],
      ),
    ),
  );

  void _onCategorySelected(bool selected, aoiId) {
    Provider.of<FilterEventTypeProvider>(context,
        listen: false).getEventID(aoiId);
    Provider.of<FilterEventTypeProvider>(context,
        listen: false).getJSONAllDatabyEventId();
    if (selected == true) {
      setState(() {
        _selecteCategorys.add(aoiId);
      });
    } else {
      setState(() {
        _selecteCategorys.remove(aoiId);
      });
    }
  }

  Future getInterestData() async {
    var url = Uri.parse(
        Constants.BASE_URL + 'Interest'); // final List<EventList> data;
    try {
      var response = await http.post(url, headers: {
        "Content-Type": "application/json",
        'authorization': 'Basic c3R1ZHlkb3RlOnN0dWR5ZG90ZTEyMw=='
      });

      isLoading = false;

      setState(() {
        if (200 == response.statusCode) {
          // print(response.body);
          final jsonResponse = json.decode(response.body.toString());
          interestModel = new InterestModel.fromJson(jsonResponse);

          isLoading = true;
          var isLoadingFuture = Future.delayed(const Duration(seconds: 3), () {
            return false;
          });
          isLoadingFuture.then((response) {
            setState(() {
              isLoading = response;
            });
          });
        }else{
          isLoading = false;
          return homeToast("Oops!,Please try again later");
        }
      });

    } catch (e) {
      isLoading = false;
      print(e);
    }

  }

  homeToast(String toast) {
    return Fluttertoast.showToast(
        msg: toast,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColor.danger_color,
        textColor: AppColor.white_color);
  }
}*/
