import 'dart:async';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kolhapur_tourism/ui/historica_monuments/model_historical_list_call_back.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

class CardHistoricalMomentsDetails extends StatefulWidget {
  final String app_title;
  final String headintTitle;
  final String paraText;
  final String address;
  final String hours;
  final String map_url;
  final String apple_url;
  String image = '';
  List<MasterImageNew>? masterImagesList = [];

  CardHistoricalMomentsDetails({
    Key? key,
    required this.app_title,
    required this.headintTitle,
    required this.paraText,
    required this.address,
    required this.hours,
    required this.image,
    this.masterImagesList,
    List<DataNew>? dataList,
    List<String>? imageList,
    required this.map_url,
    required this.apple_url,
  }) : super(key: key);

  @override
  _CardHistoricalMomentsDetailsState createState() =>
      _CardHistoricalMomentsDetailsState();
}

class _CardHistoricalMomentsDetailsState
    extends State<CardHistoricalMomentsDetails> {
  Completer<GoogleMapController> controller = Completer();
  CameraPosition? cameraPosition;
  bool showMap = false;
  Iterable markers = [];
  StreamController<bool> streamController = StreamController.broadcast();
  Stream<bool> get stream => streamController.stream;

  Set<Marker> markersMap = {};
  Set<Polyline> polyLineMap = {};

  LatLng center = const LatLng(33.738045, 73.084488);

  LatLng source = const LatLng(33.77878, 73.343543);
  LatLng destination = const LatLng(33.564435, 72.6432312);

  LatLng? _lastMapPostion;
  List<LatLng> latlngList = [];

  @override
  void initState() {
    updateDirectionDetails();
    super.initState();
  }

  @override
  void dispose() {
    streamController.close();
    super.dispose();
  }

  // _updateMarker
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          widget.masterImagesList!.isNotEmpty
              ? CarouselSlider.builder(
                  itemCount: widget.masterImagesList!.length,
                  options: CarouselOptions(
                    autoPlay: true,
                    aspectRatio: 2,
                    viewportFraction: 1,
                    enlargeCenterPage: true,
                  ),
                  itemBuilder: (context, index, realIdx) {
                    return Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        image: DecorationImage(
                          image: NetworkImage(
                              '${widget.masterImagesList![index].path}/${widget.masterImagesList![index].image}'),
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    );
                  },
                )
              : Container(),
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
                SizedBox(
                  width: 500,
                  // child : Html(
                  //   data: widget.paraText,
                  // ),
                  child: Text(
                    widget.paraText,
                    maxLines: 200,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontFamily: 'segoe-ui',
                      color: AppColors.HMDetailText,
                    ),
                  ),
                ),

                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text(
                //       'Address : ',
                //       style: TextStyle(
                //         fontSize: 16,
                //         fontFamily: 'segoe-ui',
                //         fontWeight: FontWeight.w600,
                //         color: AppColors.bookGuideDetailBoldText,
                //       ),
                //     ),
                //     Container(
                //       width: 225,
                //       child: Text(
                //         widget.address,
                //         maxLines: 2,
                //         overflow: TextOverflow.ellipsis,
                //         style: TextStyle(
                //           fontSize: 16,
                //           fontFamily: 'segoe-ui',
                //           color: AppColors.bookGuideDetailBoldText,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                Row(
                  children: [
                    Text(
                      '',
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
                // SizedBox(
                //   height: 10,
                // ),
                Row(
                  children: [
                    Icon(
                      Icons.my_location,
                      size: 20,
                      color: AppColors.btnPinkColor,
                    ),
                    TextButton(
                      onPressed: () {
                        //getDirection(widget.map_url);
                        FirebaseAnalyticsGA4().sendAnalyticsEvent(
                            'cardHistoricalMomentsDetailSn_direction_btn_click',
                            'CardHistoricalMomentsScreen',
                            'CardHistoricalMomentsScreen direction button Click');
                        _openMap();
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
                    // Icon(
                    //   Icons.share_outlined,
                    //   size: 15,
                    //   color: AppColors.btnPinkColor,
                    // ),
                    // TextButton(
                    //   onPressed: () {
                    //     // Navigator.push(context, MaterialPageRoute(
                    //     //   builder: (BuildContext context) =>
                    //     //       HomeScreen(),),
                    //     // );
                    //   },
                    //   child: Text(
                    //     'Share Location',
                    //     style: TextStyle(
                    //         color: AppColors.listTextHeadingColor,
                    //         fontFamily: 'segoe',
                    //         fontSize: 12),
                    //   ),
                    // ),
                  ],
                ),

                StreamBuilder<bool>(
                    stream: stream,
                    builder: (context, snapshot) {
                      return !showMap
                          ? const SizedBox.shrink()
                          : SizedBox(
                              height: 400,
                              child: GoogleMap(
                                  polylines: polyLineMap,
                                  markers: markersMap,
                                  onTap: (LatLng? latlng) =>
                                      //getDirection(widget.map_url),

                                      _openMap(),
                                  initialCameraPosition: cameraPosition!,
                                  mapType: MapType.normal,
                                  onMapCreated:
                                      (GoogleMapController controller) {}),
                            );
                    }),

                // Container(
                //   height: 300,
                //  color: Colors.red,
                //   child:
                //   GoogleMap(
                //     initialCameraPosition: CameraPosition(
                //       zoom: 11.0, target: LatLng(18.6011  , 73.7641),
                //     ),
                //   ), // Mapbox
                // ),

                // Container(
                //   height: 400,//MediaQuery.of(context).size.height,
                //   width: 400,//MediaQuery.of(context).size.width,
                //   child: GoogleMap(
                //     myLocationEnabled: true,
                //     myLocationButtonEnabled: true,
                //     zoomControlsEnabled: false,
                //     initialCameraPosition: CameraPosition(
                //       target: LatLng(18.6011, 73.7641),
                //       zoom: 12.0,
                //     ),
                //     onMapCreated: (GoogleMapController controller) {
                //       _controller = controller;
                //     },
                //     // markers: _markers,
                //     markers: Set.from(markers),
                //   ),
                // ),
                const SizedBox(
                  height: 40,
                )

                // Container(
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.all(
                //       Radius.circular(30),
                //     ),
                //   ),
                //   child: Image.asset(
                //     AppAssetsConstants.map_demo,
                //     fit: BoxFit.fill,
                //     height: 150,
                //   ),
                // ),

                //Rating Reviews
                // Container(
                //     margin: const EdgeInsets.only(left: 0.0, right: 0.0),
                //     child: Divider(
                //       color: Colors.grey,
                //       height: 35,
                //     )),
                // SizedBox(
                //   height: 10,
                // ),
                // Text(
                //   'Reviews & Ratings',
                //   style: TextStyle(
                //     fontSize: 16,
                //     fontFamily: 'segoe-ui',
                //     fontWeight: FontWeight.w600,
                //     color: AppColors.daysPlanParaText,
                //   ),
                // ),
                // SizedBox(
                //   height: 20,
                // ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Column(
                //       children: [
                //         Text(
                //           '4.0',
                //           style: TextStyle(
                //             fontSize: 32,
                //             fontFamily: 'segoe-ui',
                //             fontWeight: FontWeight.w600,
                //             color: AppColors.daysPlanParaText,
                //           ),
                //         ),
                //         SizedBox(
                //           height: 5,
                //         ),
                //         Row(
                //           children: [
                //             Icon(
                //               Icons.star,
                //               color: AppColors.starYellowColor,
                //               size: 25,
                //             ),
                //             Icon(
                //               Icons.star,
                //               color: AppColors.starYellowColor,
                //               size: 25,
                //             ),
                //             Icon(
                //               Icons.star,
                //               color: AppColors.starYellowColor,
                //               size: 25,
                //             ),
                //             Icon(
                //               Icons.star,
                //               color: AppColors.starYellowColor,
                //               size: 25,
                //             ),
                //             Icon(
                //               Icons.star,
                //               color: AppColors.starGreyColor,
                //               size: 25,
                //             ),
                //           ],
                //         ),
                //         SizedBox(
                //           height: 5,
                //         ),
                //         Text(
                //           'Based on 3 reviews',
                //           style: TextStyle(
                //             fontSize: 16,
                //             fontFamily: 'segoe-ui',
                //             //   fontWeight: FontWeight.w600,
                //             color: AppColors.basedReviewColor,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
          // SizedBox(
          //   height: 30,
          // ),
          // CardRating(
          //   name: "John Doe",
          //   para:
          //   'Address: Main road Radhanagari Near Bus Stand Opp Vrushali Hotel, Kolhapur - 432343',
          //   image: AppAssetsConstants.pepoleIcon,
          // ),
          // SizedBox(
          //   height: 30,
          // ),
          // CardRating(
          //   name: "James Disuza",
          //   para:
          //   'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam hendrerit nec lacus at elementum. In id arcu vitae elit viverra tincidunt sit amet ac quam.',
          //   image: AppAssetsConstants.pepoleIcon,
          // ),
          // SizedBox(
          //   height: 30,
          // ),
          // CardRating(
          //   name: "Robert",
          //   para:
          //   'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam hendrerit nec lacus at elementum. In id arcu vitae elit viverra tincidunt sit amet ac quam.',
          //   image: AppAssetsConstants.pepoleIcon,
          // ),
          // SizedBox(
          //   height: 30,
          // ),
        ],
      ),
    );
  }

  _openMap() async {
    String appleUrl = widget.apple_url;
    String googleUrl = widget.map_url;
    //print("details ------>>>>>>>");
    if (Platform.isIOS) {
      if (await canLaunch(appleUrl)) {
        await launch(
          appleUrl,
        );
      } else {
        if (await canLaunch(googleUrl)) {
          await launch(googleUrl);
        } else {
          throw 'Could not open the map.';
        }
      }
    } else {
      if (await canLaunch(googleUrl)) {
        await launch(googleUrl);
      } else {
        throw 'Could not open the map.';
      }
    }
  }

  void updateDirectionDetails() async {
    Location location = Location();
    LocationData locationData = await location.getLocation();

    addPolyLineAndMarkers(locationData);

    showMap = !showMap;
    streamController.add(showMap);
  }

  void addPolyLineAndMarkers(LocationData locationData) {
    var latLng = widget.map_url.split("=");
    var splitLatLng = [
      '${locationData.latitude ?? 0}',
      '${locationData.longitude ?? 0}'
    ];
    String latitude = '${locationData.latitude ?? 0}';
    String longitude = '${locationData.longitude ?? 0}';
    // log("Lat Long: $splitLatLng");
    if (latLng.length > 1) {
      splitLatLng = latLng[1].split(",");
      latitude = splitLatLng[0];
      longitude = splitLatLng[1];
    }

    center = LatLng(double.parse(latitude), double.parse(longitude));
    source = LatLng(double.parse(latitude), double.parse(longitude));
    destination = LatLng(double.parse(latitude), double.parse(longitude));

    _lastMapPostion = center;

    latlngList = [];
    latlngList.add(source);
    latlngList.add(destination);
    cameraPosition = CameraPosition(target: _lastMapPostion!, zoom: 15);

    markersMap.add(Marker(
        markerId: MarkerId(_lastMapPostion.toString()),
        position: _lastMapPostion!,
        infoWindow:
            InfoWindow(title: widget.headintTitle, snippet: widget.address),
        icon: BitmapDescriptor.defaultMarker));

    polyLineMap.add(Polyline(
        polylineId: PolylineId(_lastMapPostion.toString()),
        visible: true,
        points: latlngList,
        color: Colors.green));
  }

  static void navigateTo(double lat, double lng) async {
    var uri = Uri.parse(
        "https://www.google.com/maps/search/?api=1&query=16.71944293986155,74.231780692935");
    if (await canLaunch(uri.toString())) {
      await launch(uri.toString());
    } else {
      throw 'Could not launch ${uri.toString()}';
    }
  }
}
