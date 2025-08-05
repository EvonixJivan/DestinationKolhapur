import 'package:flutter/material.dart';

import '../../util/app_util.dart';

class CardClassmates extends StatefulWidget {
  String image;
  String title;
  String subtitle;
  // String icon;
  CardClassmates(
      {Key? key,
      required this.title,
      required this.image,
      required this.subtitle
      // required this.icon
      })
      : super(key: key);

  @override
  State<CardClassmates> createState() => _CardClassmatesState();
}

class _CardClassmatesState extends State<CardClassmates> {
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
              height: 140,
            ),
            Container(
              height: 139,
              width: 400,
              color: AppColors.green_card.withOpacity(0.9),
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(13, 21, 22.93, 0),
                child: Column(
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
                    const SizedBox(
                      height: 23,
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
                            padding:
                                const EdgeInsets.fromLTRB(0, 0, 8, 0),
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
