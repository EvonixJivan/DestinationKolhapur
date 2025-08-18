import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/Cards/card_shopping_destination.dart';
import 'package:kolhapur_tourism/ui/shopping_destinations/ui_handicraft_artisans.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

class ShoppingDestination extends StatefulWidget {
  const ShoppingDestination({Key? key}) : super(key: key);

  @override
  _ShoppingDestinationState createState() => _ShoppingDestinationState();
}

class _ShoppingDestinationState extends State<ShoppingDestination> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Shopping Destinations',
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
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.shoppingCart,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Personalized Handicraft",
                                    style: TextStyle(
                                      color: AppColors.shoppingCartText,
                                      fontFamily: 'segoe',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "products shine more",
                                    style: TextStyle(
                                      color: AppColors.shoppingCartText,
                                      fontFamily: 'segoe',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "Brighter.",
                                    style: TextStyle(
                                      color: AppColors.shoppingCartText,
                                      fontFamily: 'segoe',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Container(
                                    // margin: EdgeInsets.fromLTRB(10, 10, 10, bottom),
                                    child: TextButton(
                                      style: TextButton.styleFrom(
                                          backgroundColor: AppColors.btnPinkColor,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 45),
                                          shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                  color: AppColors.btnPinkColor),
                                              borderRadius:
                                                  BorderRadius.circular(5.0))),
                                      onPressed: () {
                                        FirebaseAnalyticsGA4().setCurrentScreen(
                                            "HandicraftArtisansScreen",
                                            "ShoppingDestinationScreen");
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (BuildContext context) =>
                                                const HandicraftArtisans(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'HANDICRAFT ARTISANS',
                                        style: TextStyle(
                                            fontFamily: 'seguisb',
                                            fontWeight: FontWeight.w600,
                                            fontSize: 11,
                                            color: AppColors.btnTextColor),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Container(
                                child: Image.asset(
                                  AppAssetsConstants.KTLogo,
                                  width: SizeConfig.widthMultiplier * 15,
                                  height: (SizeConfig.heightMultiplier * 15),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  CardShoppingDestination(
                    headintTitle: "DYP City Mall",
                    btnText: "Direction",
                    paraText:
                        'Address: Old Pune-Bangalore Hwy, Kawala Naka, Shahupuri, Kolhapur, Maharashtra 416003',
                    subText: 'Shopping Destinations',
                    image: AppAssetsConstants.KTLogo,
                    imagePhoneIcon: AppAssetsConstants.PhoneIcon,
                  ),
                  CardShoppingDestination(
                    headintTitle: "M J Scoth Mall",
                    btnText: "Direction",
                    paraText:
                        'Address: Shivaji Udyam Nagar, Kolhapur, Maharashtra 416001',
                    subText: 'Shopping Destinations',
                    image: AppAssetsConstants.KTLogo,
                    imagePhoneIcon: AppAssetsConstants.PhoneIcon,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
