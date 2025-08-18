import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/HelpAndSupport/Card_Help_And_Support.dart';

import '../../util/app_util.dart';

class HelpAndSupport extends StatefulWidget {
  const HelpAndSupport({Key? key}) : super(key: key);

  @override
  State<HelpAndSupport> createState() => _HelpAndSupportState();
}

class _HelpAndSupportState extends State<HelpAndSupport> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Help And Support',
            textAlign: TextAlign.left,
            style: TextStyle(
                color: AppColors.textColor,
                fontFamily: 'segoe-ui',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: 0.9),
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
            padding: const EdgeInsets.fromLTRB(30, 40, 30, 0),
            child: Column(
              children: [
                Container(
                  child: Image.asset(
                    AppAssetsConstants.support_icon,
                    height: 207,
                    width: 224,
                  ),
                ),
                Column(
                  children: [
                    Container(
                      height: 32,
                      width: 262,
                      margin: const EdgeInsets.only(top: 31, bottom: 11),
                      child: Text(
                        'How Can We Help You?',
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                            letterSpacing: 0.31,
                            color: AppColors.titleColor),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: 59,
                      width: 276,
                      child: Text(
                        'It looks like you are facing some problem. We are here to help so please get in touch with us.',
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            letterSpacing: 0.18,
                            color: AppColors.help_support_subtitle),
                        textAlign: TextAlign.center,
                      ),
                    )
                  ],
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            CardHelpAndSupport(
                                image: AppAssetsConstants.contact_us_icon,
                                title: 'Contact Us')
                          ],
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        Column(
                          children: [
                            CardHelpAndSupport(
                                image: AppAssetsConstants.email_us_icon,
                                title: 'Email Us')
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
