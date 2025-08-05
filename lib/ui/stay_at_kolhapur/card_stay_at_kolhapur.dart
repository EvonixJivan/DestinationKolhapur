import 'dart:io';

import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/stay_at_kolhapur/ui_web_view_stay_at_kolhapur.dart';
import 'package:kolhapur_tourism/ui/stay_at_kolhapur/ui_web_view_stay_at_kolhapur_iOS.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:url_launcher/url_launcher.dart';

class CardStayAtKolhapur extends StatefulWidget {
  final String Name;
  final String CName;
  final String email;
  String contact = "";
  CardStayAtKolhapur({
    Key? key,
    required this.Name,
    required this.CName,
    required this.email,
    required this.contact,
  }) : super(key: key);

  @override
  _CardStayAtKolhapurState createState() => _CardStayAtKolhapurState();
}

class _CardStayAtKolhapurState extends State<CardStayAtKolhapur> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 260,
                          child: Text(
                            widget.Name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              color: AppColors.bookGuideDetailBoldText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        widget.CName.isNotEmpty
                            ? InkWell(
                                onTap: () {
                                  _launchURL_Website();
                                },
                                child: SizedBox(
                                  width: 285,
                                  child: Text(
                                    widget.CName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'segoe-ui',
                                      color: Colors.blueAccent,
                                    ),
                                  ),
                                ),
                              )
                            : Container(),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        widget.email.isNotEmpty
                            ? InkWell(
                                onTap: () {
                                  launch("mailto:${widget.email}");
                                },
                                child: SizedBox(
                                  width: 230,
                                  child: Text(
                                    widget.email,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.blueAccent,
                                      fontSize: 14,
                                      fontFamily: 'segoe-ui',
                                    ),
                                  ),
                                ),
                              )
                            : Container(),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: widget.contact.isNotEmpty
                              ? InkWell(
                                  onTap: () {
                                    var phone =
                                        widget.contact.replaceAll(' ', '');
                                    launch("tel:$phone");
                                  },
                                  child: Text(widget.contact,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.blueAccent,
                                        fontFamily: 'segoe-ui',
                                      )),
                                )
                              : Container(),
                          //Icon(Icons.star,color: Colors.amber,size: 20,),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
              // Expanded(child: Text('')),
              // Padding(
              //   padding: const EdgeInsets.all(8.0),
              //   child:
              //   widget.contact.isNotEmpty  ?
              //   TextButton(
              //     onPressed: () async {
              //       //_launchPhoneURL(widget.contact.toString());
              //       launch("tel:${widget.contact}");
              //     },
              //     child: Image.asset(
              //       AppAssetsConstants.PhoneIcon,
              //       fit: BoxFit.cover,
              //       height: 25,
              //     ),
              //   ): Container(),
              //   //Icon(Icons.star,color: Colors.amber,size: 20,),
              // ),
            ],
          ),
        ],
      ),
    );
  }

  _launchURL_Website() async {
    if (Platform.isAndroid) {
      FirebaseAnalyticsGA4().setCurrentScreen(
          "StayAtKolhapurMailWebView", "CardStayAtKolhapurScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                StayAtKolhapurMailWebView(title: '', url: widget.CName)),
      );
    } else {
      FirebaseAnalyticsGA4().setCurrentScreen(
          "StayAtKolhapurMailWebViewIOS", "CardStayAtKolhapurScreen");
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                StayAtKolhapurMailWebViewIOS(title: '', url: widget.CName)),
      );
    }
  }
}
