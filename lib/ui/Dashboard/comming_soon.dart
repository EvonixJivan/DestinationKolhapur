import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../util/app_util.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kolhapur_tourism/model/model_near_me_locations.dart';
import '../../util/network_util.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;

class CommingSoon extends StatefulWidget {
  // CommingSoon({Key? key}) : super(key: key);

  CommingSoon({required this.dataArray, Key? key}) : super(key: key);
  List<NearMeLocations> dataArray = List.empty(growable: true);

  @override
  State<StatefulWidget> createState() {
    return CommingSoonState();
  }
}

class CommingSoonState extends State<CommingSoon> {
  LatLng showLocation = const LatLng(16.702900392778805, 74.23795572546692);
  final Set<Marker> markers = {};
  final NetworkUtil _networkUtil = NetworkUtil();
  final List<NearMeLocations> _nearMeLocationsList = List.empty(growable: true);
  late GoogleMapController mapController;
  late LocationData _location;
  var lat = 16.7050;
  var lng = 74.2433;
  late String _error;
  Location location = Location();

  @override
  void initState() {
    super.initState();
    // _getLocation();
  }

  Future<void> _getLocation() async {
    setState(() {
      _error = '';
    });
    try {
      final LocationData locationResult = await location.getLocation();
      setState(() {
        _location = locationResult;
        print("locattion kranti${_location.latitude}  ${_location.longitude}");
      });
    } on PlatformException catch (err) {
      setState(() {
        _error = err.code;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    //late GoogleMapController mapController;

    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        backgroundColor: AppColors.btnTextColor,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text(
            'Near Me',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.textColor,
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
        body: GoogleMap(
          //Map widget from google_maps_flutter package
          zoomGesturesEnabled: true, //enable Zoom in, out on map
          initialCameraPosition: CameraPosition(
            //innital position in map
            target: showLocation, //initial position
            zoom: 10.0, //initial zoom level
          ),
          markers: getmarkers(), //markers to show on map
          mapType: MapType.normal, //map type
          onMapCreated: (controller) {
            //method called when map is created
            setState(() {
              mapController = controller;
            });
          },
          myLocationEnabled: true,
        ),
      ),
    );
  }

  Set<Marker> getmarkers() {
    //markers to place on map
    // https: //democheck.in/kolhapur_tourism/uploads/category/1650028998.png
    // var dataBytes = getImageformURL();
    // print('G1--->$dataBytes');
    setState(() {
      for (var item in widget.dataArray) {
        // var iconurl =
        //     "https://democheck.in/kolhapur_tourism/uploads/category/129383333.png";
        // Uri url = Uri.parse(iconurl);
        // var dataBytes;
        // print("G1---url--->$url");
        // var request = await http.get(url);
        // print("G1---request--->$request");
        // var bytes = await request.bodyBytes;
        // dataBytes = bytes;
        // print("G1--->${item.byteData}");
        markers.add(Marker(
          //add first marker
          markerId: MarkerId(showLocation.toString()),
          position: LatLng(double.parse(item.latitude),
              double.parse(item.longitude)), //position of marker
          infoWindow: InfoWindow(
            //popup info
            title: item.title,
            snippet: item.title,
          ),
          // icon: BitmapDescriptor.defaultMarker, //Icon for Marker
          icon: item.byteData != ''
              ? BitmapDescriptor.fromBytes(item.byteData)
              : BitmapDescriptor.defaultMarker,
        ));
      }
    });

    return markers;
  }

  getImageformURL() async {
    var iconurl =
        "https: //democheck.in/kolhapur_tourism/uploads/category/1650028998.png";
    Uri url = Uri.parse(iconurl);
    Uint8List dataBytes;
    var request = await http.get(url);
    var bytes = request.bodyBytes;
    dataBytes = bytes;
    return dataBytes;
  }
  // Future nearMeLocationsAPIClicked(lat, lng) async {
  //   bool isOnline = await hasInternetConnection();

  //   
  //       
  //     try {
  //       var map = new Map<String, dynamic>();
  //       map["lat"] = lat.toString(); //"16.7050";
  //       map["long"] = lng.toString(); //"74.2433";
  //       print(' API Url:----> $nearme');
  //       showLoader(context);
  //       _networkUtil.post(Uri.parse(nearme), body: map).then((dynamic res) {
  //         try {
  //           AppLog.showLog(res.toString());
  //           NearMeLocationsCallBack nearMeLocationsApiCallBack =
  //               NearMeLocationsCallBack.fromJson(res);
  //           if (nearMeLocationsApiCallBack.result != null) {
  //             if (nearMeLocationsApiCallBack.result == AppConstants.success) {
  //               Navigator.pop(context);
  //               setState(() {
  //                 _nearMeLocationsList = nearMeLocationsApiCallBack.data;
  //               });
  //             } else {
  //               Fluttertoast.showToast(
  //                   msg: res['result'],
  //                   gravity: ToastGravity.CENTER,
  //                   toastLength: Toast.LENGTH_SHORT);
  //             }
  //           } else {
  //             Navigator.pop(context);
  //             print("False -------> ");
  //           }
  //         } catch (e) {
  //           AppLog.showLog("Error " + e.toString());
  //         }
  //       });
  //     } catch (ex) {
  //       AppLog.showLog("Error " + ex.toString());
  //       Navigator.pop(context);
  //     }
  //   } else
  //     //Navigator.pop(context);
  //     Fluttertoast.showToast(
  //       msg: 'No Internet',
  //       gravity: ToastGravity.CENTER,
  //       toastLength: Toast.LENGTH_SHORT,
  //     );
  // }

  Future<bool> _updateMarker(lat, lng) async {
    try {
      // List<Placemark> placemarks = await placemarkFromCoordinates(_lat, _lng);
      // Placemark place = placemarks[0];
      String startCoordinatesString = '($lat, $lng)';
      Marker startMarker = Marker(
          markerId: MarkerId(startCoordinatesString),
          position: LatLng(lat, lng),
          // infoWindow: InfoWindow(
          //   title: 'samp ${place.name}, ${place.locality} ',
          // ),
          icon: BitmapDescriptor.defaultMarkerWithHue(0),
          onTap: () async {
            mapController.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(
                  target: LatLng(lat, lng),
                  tilt: 50.0,
                  bearing: 45.0,
                  zoom: 20.0,
                ),
              ),
            );
          });
      // _controller = await _controller.feture;
      markers.add(startMarker);

      return true;
    } catch (e) {
      print('MAP Exception - locationScreen.dart - _updateMarker():$e');
    }
    return false;
  }

  _getLocation1() async {
    var location = Location();
    try {
      // currentLocation = (location.getLocation()) as Location;
      _location = await location.getLocation();
      lat = _location.latitude ?? 16.7050;
      lng = _location.longitude ?? 74.2433;
      //_updateMarker(_location.latitude, _location.longitude);
      //nearMeLocationsAPIClicked(lat, lng);
      setState(
          () {}); //rebuild the widget after getting the current location of the user
    } on Exception {
      print('no locaiton found');
    }
  }
}
