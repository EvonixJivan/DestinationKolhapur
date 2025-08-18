import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/Card_Challenge_For_Kids/Card_Challenge_For_Kids.dart';
import 'package:kolhapur_tourism/ui/Card_Challenge_For_Kids/Card_Classmates.dart';
import 'package:kolhapur_tourism/ui/Card_Challenge_For_Kids/Card_Trail_Challenge.dart';


import '../../util/app_util.dart';

class ChallengeForKids extends StatefulWidget {
  const ChallengeForKids({Key? key}) : super(key: key);

  @override
  State<ChallengeForKids> createState() => _ChallengeForKidsState();
}

class _ChallengeForKidsState extends State<ChallengeForKids> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Challenges for Kids',
            textAlign: TextAlign.left,
            style: TextStyle(
                color: AppColors.title_Challenge_for_kids,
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 24, 15, 53),
            child: Column(
              children: [
                ListView(
                  primary: false,
                  shrinkWrap: true,
                  children: [
                    CardChallengesForKids(
                      image: AppAssetsConstants.khidrapur,
                      title: 'QUICK CHALLENGES',
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    CardClassmates(
                      image: AppAssetsConstants.classmates_working_together,
                      title: 'TRAIL CHALLENGE FOR AGES 4-5',
                      subtitle: 'Can you be a Building Detective ?',
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    CardTrailChallenge(
                      image: AppAssetsConstants.maharaja_palace,
                      title: 'TRAIL CHALLENGE FOR AGES 8-11',
                      subtitle: 'Can you be a Building Detective ?',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
