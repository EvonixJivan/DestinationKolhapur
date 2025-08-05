
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class CustomDialog extends StatelessWidget {
  final String title;
  double padding = 16.0;
  double avatarRadius = 50.0;
  TextEditingController issueController = TextEditingController();

  CustomDialog({Key? key, 
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(padding),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: dialogContent(context),
    );
  }

  dialogContent(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(
            top: avatarRadius + padding,
            bottom: padding,
            left: padding,
            right: padding,
          ),
          margin: EdgeInsets.only(top: avatarRadius),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(padding),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10.0,
                offset: Offset(15.0, 15.0),
              ),
            ],
          ),
          child: title == 'main_dashboard'
              ? Column(
                  mainAxisSize: MainAxisSize.min, // To make the card compact
                  children: <Widget>[
                      const Text(
                        'Are you sure?',
                      ),
                      const SizedBox(height: 15.0),
                      const Text(
                        'You are going to exit the application?',
                      ),
                      const SizedBox(height: 15.0),
                      Row(
                          mainAxisSize:
                              MainAxisSize.min, // To make the card compact
                          children: <Widget>[
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: AppColors.btnTextColor,
                                  padding: const EdgeInsets.symmetric(horizontal: 40),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(30.0)),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop(false);
                                },
                                child: const Text(
                                  'NO',
                                  textAlign: TextAlign.center,
                                ),
                              ),

                              // FlatButton(
                              //   onPressed: () {
                              //     Navigator.of(context).pop(false);
                              //   },
                              //   color: AppColors.btnTextColor,
                              //   shape: new RoundedRectangleBorder(
                              //       borderRadius:
                              //           new BorderRadius.circular(30.0)),
                              //   child: new Text(
                              //     'NO',
                              //     textAlign: TextAlign.center,
                              //   ),
                              // ),
                            ),
                            const SizedBox(width: 15.0),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: AppColors.greyTextColor,
                                  padding: const EdgeInsets.symmetric(horizontal: 40),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(30.0)),
                                ),
                                onPressed: () {
                                  SystemNavigator.pop();
                                },
                                child: const Text(
                                  'YES',
                                  textAlign: TextAlign.center,
                                ),
                              ),

                              // RaisedButton(
                              //   onPressed: () {
                              //     SystemNavigator.pop();
                              //   },
                              //   color: AppColors.greyTextColor,
                              //   shape: new RoundedRectangleBorder(
                              //       borderRadius:
                              //           new BorderRadius.circular(30.0)),
                              //   child: new Text(
                              //     'YES',
                              //     textAlign: TextAlign.center,
                              //   ),
                              // ),
                            ),
                          ]),
                    ])
              : Column(
                  mainAxisSize: MainAxisSize.min, // To make the card compact
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Feel free to ask your queries or raise any issues!",
                        textAlign: TextAlign.start,
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: TextFormField(
                        controller: issueController,
                        textAlign: TextAlign.start,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.all(5),
                          hintText: "Query / Issues",
                        ),
                      ),
                    ),
                    const SizedBox(height: 15.0),
                    Row(
                        mainAxisSize:
                            MainAxisSize.min, // To make the card compact
                        children: <Widget>[
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: AppColors.btnTextColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.0)),
                              ),
                              onPressed: () {
                                Navigator.of(context)
                                    .pop(); // To close the dialog
                              },
                              child: const Text(
                                'Cancel',
                                textAlign: TextAlign.center,
                              ),
                            ),

                            // FlatButton(
                            //   onPressed: () {
                            //     Navigator.of(context)
                            //         .pop(); // To close the dialog
                            //   },
                            //   color: AppColors.btnTextColor,
                            //   shape: new RoundedRectangleBorder(
                            //       borderRadius:
                            //           new BorderRadius.circular(30.0)),
                            //   child: new Text(
                            //     'Cancel',
                            //     textAlign: TextAlign.center,
                            //   ),
                            // ),
                          ),
                          const SizedBox(width: 15.0),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: AppColors.btnTextColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.0)),
                              ),
                              onPressed: () {
                                _sendEmail(issueController.text, context);
                              },
                              child: const Text(
                                'Send',
                                textAlign: TextAlign.center,
                              ),
                            ),

                            //  RaisedButton(
                            //   onPressed: () {
                            //     _sendEmail(issueController.text, context);
                            //   },
                            //   color: AppColors.btnTextColor,
                            //   shape: new RoundedRectangleBorder(
                            //       borderRadius:
                            //           new BorderRadius.circular(30.0)),
                            //   child: new Text(
                            //     'Send',
                            //     textAlign: TextAlign.center,
                            //   ),
                            // ),
                          ),
                        ]),
                  ],
                ),
        ),
        Positioned(
          left: padding,
          right: padding,
          child: CircleAvatar(
            backgroundColor: AppColors.blue_circle,
            radius: avatarRadius,
            child: Padding(
                padding: const EdgeInsets.all(30),
                child: Image.asset('assets/images/question.png')),
          ),
        ),
      ],
    );
  }

  void _sendEmail(String text, BuildContext context) async {
    Navigator.of(context).pop();
    final String email = 'mailto:' 'shruti@evonix.co' '?subject=' 'DSRW Issue and Query' +
        '&body=' +
        text;
    try {
      // await launch(_email);
    } catch (e) {
      throw 'Unable to send mail';
    }
  }
}
