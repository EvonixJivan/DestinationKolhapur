import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kolhapur_tourism/model/model_google_latlng.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:location/location.dart';

class GMapScreen extends StatefulWidget {
  const GMapScreen({Key? key}) : super(key: key);

  @override
  State<GMapScreen> createState() => GMapScreenState();
}

class GMapScreenState extends State<GMapScreen> {
  GoogleMapController? _controller;
  Location currentLocation = Location();
  final Set<Marker> _markers1 = {};
  late LocationData _location;
  late String _error;
  var lat = 16.7050;
  var lng = 74.2433;
  final NetworkUtil _networkUtil = NetworkUtil();
  // List<GoogleMaplatLngList> locationArray = [];
  List<GoogleMaplatLngList> locationArray = List.empty(growable: true);

  Iterable markers = [];
  Iterable _markers = [];

  void getLocation() async {
    var location = await currentLocation.getLocation();
    currentLocation.onLocationChanged.listen((LocationData loc) {
      _controller?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
        target: LatLng(loc.latitude ?? 16.7050, loc.longitude ?? 74.2433),
        zoom: 12.0,
      )));
      lat = loc.latitude ?? 16.7050;
      lng = loc.longitude ?? 74.2433;
      // _updateMarker(loc.latitude, loc.longitude);
      print(loc.latitude);
      print(loc.longitude);
      setState(() {
        _markers1.add(Marker(
            markerId: const MarkerId('Home'),
            position:
                LatLng(loc.latitude ?? 16.7050, loc.longitude ?? 74.2433)));
      });
    });
  }

  _getLocation() async {
    var location = Location();
    try {
      // currentLocation = (location.getLocation()) as Location;
      _location = await location.getLocation();
      lat = _location.latitude ?? 16.7050;
      lng = _location.longitude ?? 74.2433;
      _updateMarker(_location.latitude, _location.longitude);
      // print("locationLatitude: ${currentLocation.getLocation()}");
      getNearMeLocation(lat, lng);
      setState(
          () {}); //rebuild the widget after getting the current location of the user
    } on Exception {
      print('no locaiton found');
    }
  }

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
            _controller?.animateCamera(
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
      _markers1.add(startMarker);

      return true;
    } catch (e) {
      print('MAP Exception - locationScreen.dart - _updateMarker():$e');
    }
    return false;
  }

  @override
  void initState() {
    _getLocation();
//  getNearMeLocation(lat, lng);
    setState(() {
      markers = _markers;
    });
    super.initState();

    // setState(() {
    //   getLocation();
    // });
  }

  void setmarker() {
    print("g1...${locationArray.length}");

    _markers = Iterable.generate(locationArray.length, (index) {
      return Marker(
          markerId: MarkerId(locationArray[index].id.toString()),
          position: LatLng(
            double.parse(locationArray[index].lat),
            double.parse(locationArray[index].lon),
          ),
          onTap: () {
            //this is what you're looking for!
            setState(() {
// getDirection(
//                   'https://maps.googleapis.com/maps/api/directions/json?origin=${lat},${lng}&destination=${locationArray[index].lat},${locationArray[index].lon}&key=AIzaSyBIL4Ef-4n7bbECg6GRenWAzyK8BqTrDSQ');
              // getDirection(
              //     'https://maps.google.com/maps?daddr=${locationArray[index].lat},${locationArray[index].lon}');
            });
          },
          infoWindow: InfoWindow(title: locationArray[index].title));
    });
    markers = _markers;
  }

  @override
  Widget build(BuildContext context) {
    
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
            title: Text(
              'Near Me',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: AppColors.textColor,
                  fontFamily: 'segoe-ui',
                  fontWeight: FontWeight.w400,
                  fontSize: 18),
            ),
            leading: IconButton(
              icon: const Icon(FontAwesomeIcons.chevronLeft,
                  color: Colors.black,
                  // Colors.black
                  size: 18),
              onPressed: () => Navigator.of(context).pop(),
            ),
            centerTitle: true,
            backgroundColor: AppColors.btnTextColor,
            bottom: PreferredSize(
                preferredSize: const Size.fromHeight(4.0),
                child: Container(
                  color: AppColors.btnTextColor,
                  height: 4.0,
                ))),
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: GoogleMap(
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            initialCameraPosition: CameraPosition(
              target: LatLng(lat, lng),
              zoom: 12.0,
            ),
            onMapCreated: (GoogleMapController controller) {
              _controller = controller;
            },
            // markers: _markers,
            markers: Set.from(markers),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(
            Icons.location_searching,
            color: Colors.blue,
          ),
          onPressed: () {
            getLocation();
            // _getLocation();
          },
        ),
      ),
    );
  }

  Future getNearMeLocation(lat, lng) async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
      try {
        var map = <String, dynamic>{};
        map["lat"] = lat.toString();
        map["long"] = lng.toString();

        print(map);
        print(' API Url:----> $nearme');
        showLoader(context);
        _networkUtil.post(Uri.parse(nearme), body: map).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());

            GoogleMaplatLngCallback googleMapCallBack =
                GoogleMaplatLngCallback.fromJson(res);
            if (googleMapCallBack.result != null) {
              if (googleMapCallBack.result == AppConstants.success) {
                Navigator.pop(context);
                setState(() {
                  locationArray = googleMapCallBack.data;
                  setmarker();
                  // _markers = Iterable.generate(locationArray.length, (index) {
                  //   return Marker(
                  //       markerId: MarkerId(locationArray[index].id),
                  //       position: LatLng(
                  //         locationArray[index].lat,
                  //         locationArray[index].lon,
                  //       ),
                  //       infoWindow:
                  //           InfoWindow(title: locationArray[index].title));
                  // });
                });
              } else {
                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
            Navigator.pop(context);
            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      //Navigator.pop(context);
      Navigator.pop(context);
    }
    // Fluttertoast.showToast(
    //   msg: 'No Internet',
    //   gravity: ToastGravity.CENTER,
    //   toastLength: Toast.LENGTH_SHORT,
    // );
  }
}
