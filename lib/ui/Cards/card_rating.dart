
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class CardRating extends StatefulWidget {
  final String name;
  final String para;
  String image = '';


 CardRating({Key? key,
   required this.name,
   required this.para,
   required this.image,

 }) : super(key: key);

  @override
  _CardRatingState createState() => _CardRatingState();
}

class _CardRatingState extends State<CardRating> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
                        Row(
                          children: [
                            Text( widget.name,
                              style: TextStyle(fontSize: 12,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w800,
                                color: AppColors.paraColor,
                              ),
                            ),
                           SizedBox(width:  SizeConfig.widthMultiplier * 35,),
                            Text( '1 day go',
                              style: TextStyle(fontSize: 8,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w600,
                                color: AppColors.DaysGoColor,

                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5,),
                        Row(
                          children: [
                            Icon(Icons.star,color: AppColors.starYellowColor,size: 15,),
                            Icon(Icons.star,color: AppColors.starYellowColor,size: 15,),
                            Icon(Icons.star,color: AppColors.starYellowColor,size: 15,),
                            Icon(Icons.star,color: AppColors.starYellowColor,size: 15,),
                            Icon(Icons.star,color: AppColors.starYellowColor,size: 15,),
                            const SizedBox(width: 5,),
                            Text('5.0',
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w800,
                                color: AppColors.daysPlanParaText,
                              ),),

                          ],
                        ),
                        const SizedBox(height: 10,),
                        SizedBox(
                          width: SizeConfig.widthMultiplier * 68,
                          child: Text( widget.para,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 10,
                              fontFamily: 'segoe-ui',
                            ),
                          ),
                        ),
                        const SizedBox(height: 10,),

                      ],
                    ),
                  ),


                ]

            ),


          ),






        ],
      ),

    );
  }
}
