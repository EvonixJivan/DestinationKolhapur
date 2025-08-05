import 'package:flutter/material.dart';

import '../../util/app_util.dart';

class CardTrailChallenge extends StatefulWidget {
  String title;
  String image;
  String subtitle;
  CardTrailChallenge(
      {Key? key,
      required this.title,
      required this.subtitle,
      required this.image})
      : super(key: key);

  @override
  State<CardTrailChallenge> createState() => _CardTrailChallengeState();
}

class _CardTrailChallengeState extends State<CardTrailChallenge> {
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
        height: 279,
        width: 346,
        child: Column(
          children: <Widget>[
            Image.asset(
              widget.image,
              fit: BoxFit.cover,
              width: 400,
              height: 125,
            ),
            Container(
              height: 154,
              width: 400,
              color: AppColors.light_pink_card.withOpacity(0.9),
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(13, 12, 22.93, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 54,
                      width: 230,
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'seguiemj',
                            fontWeight: FontWeight.w400,
                            fontSize: 20,
                            letterSpacing: 1.0),
                        textAlign: TextAlign.left,
                      ),
                    ),
                    const SizedBox(
                      height: 21,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          height: 42,
                          width: 170,
                          child: Text(
                            widget.subtitle,
                            style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w400,
                                fontSize: 16,
                                letterSpacing: 0.8),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                        ),
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 0, 8, 0),
                            child: Image.asset(
                              AppAssetsConstants.arrow_icon,
                              height: 34.88,
                              width: 34.88,
                            ),
                          ),
                        ),
                      ],
                    ),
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
