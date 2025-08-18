
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/food_experience/card_food_experience_details.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class FoodExperienceDetails extends StatefulWidget {
  const FoodExperienceDetails({Key? key}) : super(key: key);

  @override
  _FoodExperienceDetailsState createState() => _FoodExperienceDetailsState();
}

class _FoodExperienceDetailsState extends State<FoodExperienceDetails> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Food Experiences kkkkkkkkk',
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
                  CardFoodExperienceDetails(
                      headintTitle: 'Barbeque Nation',
                      hours: 'Closed ⋅ Opens 7AM Thu',
                      location: 'DYP City Mall',
                      phoneno: '0231 252 4999',
                      address:
                          'Sayaji Hotel, 2104/15, E Ward, 9th Floor, Old Pune-Bangalore Hwy, Kawala Naka, Kolhapur, Maharashtra 416003',
                      image: AppAssetsConstants.historical_momentColor,
                      health: 'Reservations required',
                      Reservation: 'eazydiner.com'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
