
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:url_launcher/url_launcher.dart';

class CardEmergencyServices extends StatefulWidget {
  final String title;
  String image;
  String contanct_no;

  CardEmergencyServices(
      {Key? key,
      required this.title,
      required this.image,
      required this.contanct_no})
      : super(key: key);

  @override
  State<CardEmergencyServices> createState() => _CardEmergencyServicesState();
}

class _CardEmergencyServicesState extends State<CardEmergencyServices> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      child: Container(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Image.network(
                  widget.image,
                  height: 80,
                  width: 80,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(widget.title,
                      style: const TextStyle(
                          fontFamily: 'segeo-ui',
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: () async {
                    FirebaseAnalyticsGA4().sendAnalyticsEvent(
                        'emergencyServicesSn_call_icon_click',
                        'EmergencyServicesScreen',
                        'EmergencyServicesScreen call icon Click for ${widget.title}');

                    launch("tel:${widget.contanct_no}");
                  },
                  child: Image.asset(
                    AppAssetsConstants.PhoneIcon,
                    fit: BoxFit.cover,
                    height: 25,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  call(String contact) async {
    try {
      await launch("tel://$contact");
    } catch (_e) {
      print(_e);
    }
  }
}
