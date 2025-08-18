import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

import 'card_parks_gardens_details.dart';
class ParksGardensDetails extends StatefulWidget {
  const ParksGardensDetails({Key? key}) : super(key: key);

  @override
  _ParksGardensDetailsState createState() => _ParksGardensDetailsState();
}

class _ParksGardensDetailsState extends State<ParksGardensDetails> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Parks and Gardens',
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
        body: Stack(
          children: <Widget>[
      
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
              child: ListView(
                children: [
                  CardParksGardensDetails(
                    headintTitle: "Botanical Gardens",
                    hours: 'Closed ⋅ Opens 7AM Thu',
                    location: 'Park in Kolhapur, Maharashtra',
                    address: 'Old Pune-Bangalore Hwy, Kawala Naka, Shahupuri, Kolhapur, Maharashtra 416003',
                    image: AppAssetsConstants.historical_momentColor,
      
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
