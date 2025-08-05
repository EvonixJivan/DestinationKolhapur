import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class CardChallengesForKids extends StatefulWidget {
  String image;
  String title;
  // String icon;
  CardChallengesForKids({
    Key? key,
    required this.title,
    required this.image,
    // required this.icon
  }) : super(key: key);

  @override
  State<CardChallengesForKids> createState() => _CardChallengesForKidsState();
}


class _CardChallengesForKidsState extends State<CardChallengesForKids> {

@override
  void initState() {
    // TODO: implement initState
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shadowColor: Colors.grey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
      child: SizedBox(
        height: 408,
        width: 346,
        child: Column(
          children: <Widget>[
            Image.asset(
              widget.image,
              fit: BoxFit.cover,
              width: 400,
              height: 254,
            ),
            Container(
              height: 154,
              width: 400,
              color: AppColors.pink_card.withOpacity(0.9),
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(27, 26, 0, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'seguiemj',
                          fontWeight: FontWeight.w400,
                          fontSize: 20,
                          letterSpacing: 1.0),
                      textAlign: TextAlign.left,
                    ),
                    Expanded(
                      flex: 1,
                      child: Padding(
                        padding:
                            const EdgeInsets.fromLTRB(55, 40, 33.13, 26.13),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Image.asset(
                              AppAssetsConstants.arrow_icon,
                              height: 34.88,
                              width: 34.88,
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
