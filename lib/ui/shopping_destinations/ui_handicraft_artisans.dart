import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/food_experience/card_gourmet_food.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
class HandicraftArtisans extends StatefulWidget {
  const HandicraftArtisans({Key? key}) : super(key: key);

  @override
  _HandicraftArtisansState createState() => _HandicraftArtisansState();
}

class _HandicraftArtisansState extends State<HandicraftArtisans> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Handicraft Artisans',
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
                    AppAssetsConstants.Handicraft_Artisans,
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
                                text: 'Handicraft Artisans',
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
                  height: 25,),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                  child: Row(
                    children: [
                      Text('List of Artisans',
                        style: TextStyle(
                          color: AppColors.txtSubTextColor,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
      
                        ),),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                  child: Column(
                    children: [
      
                      ListView(
                        shrinkWrap: true,
                        children: [
                          CardGourmetFood(
                            name : "Kranti Namdev Patil",
                            address : 'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
                            image:  AppAssetsConstants.pepoleIcon,
                            phoneNo: 'Phone Number: +91 8308368614',
                            items: 'List of Items: Moong Papad, Mango Pickle, Home-made Masala and much more..',
                          ),
                          CardGourmetFood(
                            name : "Kranti Namdev Patil",
                            address : 'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
                            image:  AppAssetsConstants.user,
                            phoneNo: 'Phone Number: +91 8308368614',
                            items: 'List of Items: Moong Papad, Mango Pickle, Home-made Masala and much more..',
                          ),
                          CardGourmetFood(
                            name : "Kranti Namdev Patil",
                            address : 'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
                            image:  AppAssetsConstants.user,
                            phoneNo: 'Phone Number: +91 8308368614',
                            items: 'List of Items: Moong Papad, Mango Pickle, Home-made Masala and much more..',
                          ),
                          CardGourmetFood(
                            name : "Kranti Namdev Patil",
                            address : 'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
                            image:  AppAssetsConstants.user,
                            phoneNo: 'Phone Number: +91 8308368614',
                            items: 'List of Items: Moong Papad, Mango Pickle, Home-made Masala and much more..',
                          ),
      
                        ],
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
}
