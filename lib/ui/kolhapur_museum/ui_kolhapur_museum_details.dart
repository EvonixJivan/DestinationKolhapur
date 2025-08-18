import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/spiritual_abodes/card_spiritual_abodes_details.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class KolhapurMuseumDetails extends StatefulWidget {
  const KolhapurMuseumDetails({Key? key}) : super(key: key);

  @override
  _KolhapurMuseumDetailsState createState() => _KolhapurMuseumDetailsState();
}

class _KolhapurMuseumDetailsState extends State<KolhapurMuseumDetails> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Kolhapur Museum yyyyyyyyyy',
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
                  CardSpiritualAbodesDetails(
                    headintTitle: "V. S. Khandekar Memorial Museum",
                    hours: 'Closed ⋅ Opens 7AM Thu',
                    paraText:
                        'In 2005, this museum was built in the Bhabha Bhavan building of Shivaji University for the memory of alias Bhausaheb Khandekar. The first Jnanpith winners Khandekar and the University of Shivaji have long term relation. From this, the Kaladanas were created to preserve their memory. After visiting here Khandekar\'s life and material is introduced.',
                    address: 'JM8P+963, Khidrapur, Maharashtra 416108',
                    image: AppAssetsConstants.historical_momentColor,
                    Deity: 'Shiva',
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
