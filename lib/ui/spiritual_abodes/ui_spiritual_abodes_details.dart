
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/spiritual_abodes/card_spiritual_abodes_details.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class SpiritualAbodesDetails extends StatefulWidget {
  const SpiritualAbodesDetails({Key? key}) : super(key: key);

  @override
  _SpiritualAbodesDetailsState createState() => _SpiritualAbodesDetailsState();
}

class _SpiritualAbodesDetailsState extends State<SpiritualAbodesDetails> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Spiritual Abodes',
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
                    headintTitle: "Kopeshwar Temple",
                    hours: 'Closed ⋅ Opens 7AM Thu',
                    paraText: 'Kopeshwar Temple is at Khidrapur, Kolhapur district, Maharashtra. It is at the border of Maharashtra and Karnataka. It is also accessible from Sangli as well. It was built in the 12th century by Shilahara king Gandaraditya between 1109 and 1178 CE',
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
