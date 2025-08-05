import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class CardQuickChallenge extends StatefulWidget {
  String title;
  String content;
  String button;
  CardQuickChallenge(
      {Key? key,
      required this.title,
      required this.content,
      required this.button})
      : super(key: key);

  @override
  State<CardQuickChallenge> createState() => _QuickChallengeState();
}

class _QuickChallengeState extends State<CardQuickChallenge> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.pink_card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 13, 24, 0),
        child: SizedBox(
          height: 203,
          width: 337,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                    fontFamily: 'segoe-ui',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color(0xFFFFFFFF)),
                textAlign: TextAlign.left,
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                children: [
                  Text(
                    widget.content,
                    style: const TextStyle(
                        fontFamily: 'segoe-ui',
                       // fontWeight: FontWeight.w400,
                        fontSize: 16,
                        overflow: TextOverflow.ellipsis,
                        color: Color(0xFFFFFFFF)),
                    maxLines: 5,
                    textAlign: TextAlign.left,
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 39,
                width: 290,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFFFFF)),
                  child: Text(
                    widget.button,
                    style: TextStyle(
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: AppColors.pink_card),
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
