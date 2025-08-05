import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

import '../../util/size_config.dart';

class CommentsCard extends StatefulWidget {
  String name;
  String time;
  String comments;
  String image;
  CommentsCard(
      {Key? key,
      required this.name,
      required this.time,
      required this.comments,
      required this.image})
      : super(key: key);

  @override
  State<CommentsCard> createState() => _CommentsCardState();
}

class _CommentsCardState extends State<CommentsCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
      child: SizedBox(
        height: 76,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              // onTap: () {
              //   setState(() {});
              // },
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                      child: SizedBox(
                        height: 34,
                        width: 35,
                        child: Image.asset(widget.image),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.name,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.name_comments),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                widget.time,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 8,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w600,
                                    wordSpacing: 0.18,
                                    color: AppColors.time),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 240,
                                child: Text(
                                  widget.comments,
                                  maxLines: 3,
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontFamily: 'segoe-ui',
                                      fontWeight: FontWeight.w300,
                                      overflow: TextOverflow.ellipsis,
                                      color: AppColors.comments_details,
                                      height: 2.0),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(40, 15, 0, 0),
                          child: Image.asset(
                            AppAssetsConstants.delete_icon,
                            width: SizeConfig.widthMultiplier * 3,
                            height: (SizeConfig.heightMultiplier * 3),
                          ),
                        ),
                      ],
                    ),
                    // SizedBox(height: 20,),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}
