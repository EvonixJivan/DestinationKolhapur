import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';
class CardGourmetFood extends StatefulWidget {

  final String name;
  final String address;
  final String phoneNo;
  final String items;
  String image = "";
  CardGourmetFood({Key? key,
  required this.name,
  required this.address,
  required this.phoneNo,
  required this.items,
  required this.image,


  }) : super(key: key);

  @override
  _CardGourmetFoodState createState() => _CardGourmetFoodState();
}

class _CardGourmetFoodState extends State<CardGourmetFood> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          InkWell(

            onTap: (){
              setState(() {
              });
            },
            child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:
                  SizedBox(
                    height: 35,
                    child: CircleAvatar(
                      backgroundImage: AssetImage(widget.image),
                    ),),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text( widget.name,
                        style: const TextStyle(fontSize: 14,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w600,

                        ),
                      ),
                      const SizedBox(height: 5,),
                      SizedBox(
                        width: SizeConfig.widthMultiplier * 60,
                        child:
                        // Text( "Address: "+ widget.address,
                        //   maxLines: 3,
                        //   overflow: TextOverflow.ellipsis,
                        //   style: TextStyle(fontSize: 12,
                        //     fontFamily: 'segoe-ui',
                        //   ),
                        // ),

                        RichText(
                          maxLines: 3,
                         overflow: TextOverflow.ellipsis,
                          text: TextSpan(

                            style: const TextStyle(
                              //color: AppColors.greyTextColor,
                              fontSize: 12,
                              fontFamily: 'segoe-ui',
                           //   color: AppColors.lightTextColor,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                  text: "Address: " ,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w800,
                                  )),
                              TextSpan(
                                  text: widget.address,
                                  style: TextStyle(
                                    color: AppColors.lightTextColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w400,
                                  )),
                            ],
                          ),
                        ),



                      ),
                      const SizedBox(height: 5,),
                      // Text( widget.phoneNo,
                      //   style: TextStyle(fontSize: 12,
                      //     fontFamily: 'segoe-ui',
                      //     // fontWeight: FontWeight.w600,
                      //
                      //   ),
                      //
                      // ),

                      RichText(
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(

                          style: const TextStyle(
                            //color: AppColors.greyTextColor,
                            fontSize: 12,
                            fontFamily: 'segoe-ui',
                            //   color: AppColors.lightTextColor,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                                text: "Phone Number : " ,
                                style: TextStyle(
                                  color: AppColors.textColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w800,
                                )),
                            TextSpan(
                                text: widget.phoneNo,
                                style: TextStyle(
                                  color: AppColors.lightTextColor,
                                  fontFamily: 'segoe-ui',
                                  fontWeight: FontWeight.w400,
                                )),
                          ],
                        ),
                      ),


                      const SizedBox(height: 5,),
                      SizedBox(

                        width: SizeConfig.widthMultiplier * 60,

                        child:
                        // Text( widget.items,
                        //   maxLines: 3,
                        //   overflow: TextOverflow.ellipsis,
                        //   style: TextStyle(fontSize: 12,
                        //     fontFamily: 'segoe-ui',
                        //   ),
                        // ),

                        RichText(
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(

                            style: const TextStyle(
                              //color: AppColors.greyTextColor,
                              fontSize: 12,
                              fontFamily: 'segoe-ui',
                              //   color: AppColors.lightTextColor,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                  text: "List of Items : " ,
                                  style: TextStyle(
                                    color: AppColors.textColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w800,
                                  )),
                              TextSpan(
                                  text: widget.items,
                                  style: TextStyle(
                                    color: AppColors.lightTextColor,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w400,
                                  )),
                            ],
                          ),
                        ),

                      ),

                    ],
                  ),
                ),


              ]

            ),

          ),
          Row(
            children:[
              const Expanded(child: Text('')),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 15, 0),
                child: Image.asset(
                  AppAssetsConstants.phone_icon1,

                  width: SizeConfig.widthMultiplier * 6,
                  height: (SizeConfig.heightMultiplier * 6),
                ),
              ),
            ],
          ),





        ],
      ),

    );
  }
}
