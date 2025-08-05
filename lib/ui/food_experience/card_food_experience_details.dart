import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/ui/Cards/card_rating.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

final List<String> imgList = [
  'assets/images/New_Palace.png',
  'assets/images/New_Palace1.png',
  'assets/images/panhalaFort.png',
  'assets/images/VishalgarhFort.png',
  'assets/images/New_Palace1.png',
  'assets/images/panhalaFort.png'
];

class CardFoodExperienceDetails extends StatefulWidget {
  final String headintTitle;
  final String location;
  final String address;
  final String hours;
  final String phoneno;
  final String health;
  final String Reservation;
  String image = '';

  CardFoodExperienceDetails({
    Key? key,
    required this.headintTitle,
    required this.location,
    required this.address,
    required this.hours,
    required this.phoneno,
    required this.health,
    required this.Reservation,
    required this.image,
  }) : super(key: key);

  @override
  _CardFoodExperienceDetailsState createState() =>
      _CardFoodExperienceDetailsState();
}

class _CardFoodExperienceDetailsState extends State<CardFoodExperienceDetails> {
  final List<Widget> imageSliders = imgList
      .map((item) => Container(
            child: Container(
              margin: const EdgeInsets.all(5.0),
              child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                  child: Stack(
                    children: <Widget>[
                      //Image.network(item, fit: BoxFit.cover, width: 1000.0),
                      Image.asset(
                        item,
                        fit: BoxFit.cover,
                        width: 1000.0,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 0, 8),
                            child: Container(
                              //  margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                              alignment: Alignment.bottomLeft,
                              child: TextButton.icon(
                                style: TextButton.styleFrom(
                                  textStyle:
                                      TextStyle(color: AppColors.btnPinkColor),
                                  backgroundColor: Colors.white,
                                  //alignment: Alignment.bottomLeft,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                ),
                                onPressed: () => {},
                                icon: Icon(
                                  Icons.star,
                                  color: AppColors.starYellowColor,
                                  size: 20,
                                ),
                                label: Text(
                                  '4.0/5.0',
                                  style: TextStyle(
                                    color: AppColors.btnPinkColor,
                                    fontSize: 12,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )),
            ),
          ))
      .toList();
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CarouselSlider(
            items: imageSliders,
            //  carouselController: _controller,
            options: CarouselOptions(
                //autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 1,
                aspectRatio: 2,
                onPageChanged: (index, reason) {
                  setState(() {
                    //     _current = index;
                  });
                }),
          ),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.headintTitle,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'segoe-ui',
                    fontWeight: FontWeight.w800,
                    color: AppColors.bookGuideDetailBoldText,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      'Location : ',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    Text(
                      widget.location,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Address : ',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    SizedBox(
                      width: 260,
                      child: Text(
                        widget.address,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'segoe-ui',
                          color: AppColors.bookGuideDetailBoldText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      'Hours : ',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    Text(
                      widget.hours,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      'Health and safety : ',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    Text(
                      widget.health,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      'Phone Number : ',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    Text(
                      widget.phoneno,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Image.asset(
                      AppAssetsConstants.PhoneIcon,
                      fit: BoxFit.cover,
                      height: 18,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      'Reservation : ',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        fontWeight: FontWeight.w600,
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                    Text(
                      widget.Reservation,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'segoe-ui',
                        color: AppColors.bookGuideDetailBoldText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Icon(
                      Icons.my_location,
                      size: 20,
                      color: AppColors.btnPinkColor,
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigator.push(context, MaterialPageRoute(
                        //   builder: (BuildContext context) =>
                        //       HomeScreen(),),
                        // );
                      },
                      child: Text(
                        'Direction',
                        style: TextStyle(
                            color: AppColors.listTextHeadingColor,
                            fontFamily: 'segoe',
                            fontWeight: FontWeight.w800,
                            fontSize: 14),
                      ),
                    ),
                    const Expanded(child: Text('')),
                    Icon(
                      Icons.share_outlined,
                      size: 15,
                      color: AppColors.btnPinkColor,
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigator.push(context, MaterialPageRoute(
                        //   builder: (BuildContext context) =>
                        //       HomeScreen(),),
                        // );
                      },
                      child: Text(
                        'Share Location',
                        style: TextStyle(
                            color: AppColors.listTextHeadingColor,
                            fontFamily: 'segoe',
                            fontSize: 12),
                      ),
                    ),
                  ],
                ),
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(30),
                    ),
                  ),
                  child: Image.asset(
                    AppAssetsConstants.KTLogo,
                    fit: BoxFit.cover,
                    height: 150,
                  ),
                ),
                Container(
                    margin: const EdgeInsets.only(left: 0.0, right: 0.0),
                    child: const Divider(
                      color: Colors.grey,
                      height: 35,
                    )),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'Reviews & Ratings',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'segoe-ui',
                    fontWeight: FontWeight.w600,
                    color: AppColors.daysPlanParaText,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          '4.0',
                          style: TextStyle(
                            fontSize: 32,
                            fontFamily: 'segoe-ui',
                            fontWeight: FontWeight.w600,
                            color: AppColors.daysPlanParaText,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: AppColors.starYellowColor,
                              size: 25,
                            ),
                            Icon(
                              Icons.star,
                              color: AppColors.starYellowColor,
                              size: 25,
                            ),
                            Icon(
                              Icons.star,
                              color: AppColors.starYellowColor,
                              size: 25,
                            ),
                            Icon(
                              Icons.star,
                              color: AppColors.starYellowColor,
                              size: 25,
                            ),
                            Icon(
                              Icons.star,
                              color: AppColors.starGreyColor,
                              size: 25,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          'Based on 2 reviews',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'segoe-ui',
                            //   fontWeight: FontWeight.w600,
                            color: AppColors.basedReviewColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          CardRating(
            name: "Kranti Namdev Patil",
            para:
                'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
            image: AppAssetsConstants.KTLogo,
          ),
          const SizedBox(
            height: 10,
          ),
          const SizedBox(
            height: 60,
          ),
        ],
      ),
    );
  }
}
