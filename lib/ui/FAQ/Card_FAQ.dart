import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class CardFAQ extends StatefulWidget {
  final String question;
  final String answer;

  const CardFAQ({
    Key? key,
    required this.question,
    required this.answer,
  }) : super(key: key);

  @override
  _CardFAQState createState() => _CardFAQState();
}

class _CardFAQState extends State<CardFAQ> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          ExpansionTile(
            collapsedIconColor: AppColors.btnPinkColor,
            iconColor: AppColors.btnPinkColor,
            title: Text(
              widget.question,
              style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'segoe-ui',
                  color: AppColors.faqTitleTextColor,
                  letterSpacing: 0.2),
            ),
            children: <Widget>[
              ListTile(
                title: Text(
                  widget.answer,
                  style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'segoe-ui',
                      color: AppColors.faqTitleTextColor,
                      wordSpacing: 0.1,
                      height: 1.5),
                ),
              ),
              const SizedBox(
                height: 10,
              )
            ],
          ),
        ],
      ),
    );
  }
}
