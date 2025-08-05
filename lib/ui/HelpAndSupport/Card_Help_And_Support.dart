import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:url_launcher/url_launcher.dart';

class CardHelpAndSupport extends StatefulWidget {
  String image;
  String title;
  CardHelpAndSupport({Key? key, required this.image, required this.title})
      : super(key: key);

  @override
  State<CardHelpAndSupport> createState() => _CardHelpAndSupportState();
}

class _CardHelpAndSupportState extends State<CardHelpAndSupport> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shadowColor: Colors.grey,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
          side: BorderSide(color: Colors.grey.withOpacity(0.05), width: 2)),
      child: SizedBox(
        height: 141,
        width: 125,
        child: Column(
          children: [
            InkWell(
              onTap: () {
                if (widget.title.contains("Contact")) {
                  print("G1---->el:${appInfoData.data.phone_no}");
                  FirebaseAnalyticsGA4().sendAnalyticsEvent(
                      'helpsupportSn_contact_button_click',
                      'CardHelpAndSupportScreen',
                      'CardHelpAndSupportScreen contact button Click');
                  launch("tel:${appInfoData.data.phone_no}");
                } else if (widget.title.contains("Email Us")) {
                  print("G1---->email:${appInfoData.data.email}");
                  FirebaseAnalyticsGA4().sendAnalyticsEvent(
                      'helpsupportSn_email_button_click',
                      'CardHelpAndSupportScreen',
                      'CardHelpAndSupportScreen emial button Click');
                  launch("mailto:${appInfoData.data.email}?%20plugin");
                }
              },
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 31, 0, 0),
                    child: Container(
                        child:
                            Image.asset(widget.image, height: 45, width: 45)),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 19, 32, 25),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 16,
                          width: 61,
                          child: Text(
                            widget.title,
                            style: const TextStyle(
                                fontFamily: 'segoe-ui',
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                letterSpacing: 0.16),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
