
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class FirebaseAnalyticsGA4 {
  Future<void> sendAnalyticsEvent(
      String eventName, String screenName, String description) async {
    FirebaseAnalytics analytics = FirebaseAnalytics.instance;
    FirebaseAnalyticsObserver observer =
        FirebaseAnalyticsObserver(analytics: analytics);
    analytics.logEvent(
      name: eventName,
      parameters: <String, dynamic>{
        'screen_name': screenName,
        'description': description,
      },
    );
  }

  Future<void> setCurrentScreen(String screenName, String formScreen) async {
    FirebaseAnalytics analytics = FirebaseAnalytics.instance;
    FirebaseAnalyticsObserver observer =
        FirebaseAnalyticsObserver(analytics: analytics);
    analytics.setCurrentScreen(
      screenName: screenName,
      screenClassOverride: formScreen,
    );
  }
}

Future<bool> hasInternetConnection() async {
  final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());

  if (connectivityResult.contains(ConnectivityResult.mobile)) {
    print("G1----isInternet---->true");

    return true;
  } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
    print("G1----isInternet---->true");

    return true;
  } else if (connectivityResult.contains(ConnectivityResult.none)) {
    print("G1----isInternet---->false");

    return false;
  }
  print("G1----isInternet---->false");

  return false;
}
