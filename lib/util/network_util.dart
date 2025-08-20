import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:kolhapur_tourism/util/loader.dart';

const isProd = true;

const base_url = 'http://kolhapur.democheck.in/api/';
const base_url_main = 'http://kolhapur.democheck.in/';

// const googleAPKKEY = 'AIzaSyAXy04gfP5gPPfuUcFFBw5ezu-bkqQjmPo';
// const googleAPKKEY = 'AIzaSyDStG2HwNQLk6z1YKWxGyAHSevWLkWD7o8';
const googleAPKKEY = 'AIzaSyDZczRSGh3NE3U9rXJF9BFfq0oert3KKcY';

// const ByTrainurl_base_Path =
//     'http://kolhapur.democheck.in/Kolhapur%20Railway%20Time.pdf';
const ByTrainurl_base_Path = '$base_url_main%20Railway%20Time.pdf';
// const ByRoadurl_base_Path =
//     'http://kolhapur.democheck.in/Kolhapur%20Railway%20Time.pdf';
const ByRoadurl_base_Path = '$base_url_main%20Railway%20Time.pdf';
const ByAir_base_Path = 'https://www.flightradar24.com/data/airports/klh';

const logout = '${base_url}general/logout_user';
const batchListAPI = '${base_url}general/batch_list';
//Auth
const login = '${base_url}login';
const verifyotp = '${base_url}verifyotp';
const register = '${base_url}register';
const forgot_password = '${base_url}forgot_password';
//dashboard
const dashboardSlider = '${base_url}frontend_slider';
//listing
const categories = '${base_url}categories';
const main_master = '${base_url}main_master';
//TravelAgent
const travel_agents = '${base_url}travel_agents';
//KolhapurDarshan
const kolhapur_heighlight = '${base_url}kolhapur_heighlight';
//emergency_services
const emergency_services = '${base_url}emergency_services';
//emergency_services
const languages = '${base_url}languages';

const appInfo = '${base_url}app_info';

//LanguageTranslator
const languageTranlator = 'https://translate.google.com/?sl=mr&tl=en';
//Weather
// const weatherWeb = 'https://democheck.in/kolhapur_tourism/weather.html';
const weatherWeb =
    'https://www.accuweather.com/en/in/kolhapur/189317/daily-weather-forecast/189317';

const way_to_travel = '${base_url}way_to_travel';
const challenges = '${base_url}challenges';
const home_chefs = '${base_url}home_chefs';
const update_profile = '${base_url}update_profile';
const change_password = '${base_url}change_password';
const guide_list = '${base_url}guide_list';
const guide_details = '${base_url}guide_details';
const selectedLanguages = '${base_url}languages';
const current_event = '${base_url}current_event';
const states = '${base_url}states';
const city = '${base_url}city';
//CUstomizedPlan
const sub_category = '${base_url}sub_category';
const customize_plan = '${base_url}customize_plan';
const max_count = '${base_url}max_count';
//DayPlan
const days_plan = '${base_url}days_plan';
const days_list = '${base_url}days_list';
const restaurant_details = '${base_url}restaurant_details';
const news_events = '${base_url}news_events';
const nearme = '${base_url}nearme';
const updateUserActiveDactive = '${base_url}update_user_status';

class NetworkUtil {
  static final NetworkUtil _instance = NetworkUtil.internal();
  NetworkUtil.internal();

  factory NetworkUtil() => _instance;
   final JsonDecoder _decoder = const JsonDecoder();

  Future<dynamic> get(Uri url) {
    return http.get(url).then((http.Response response) {
      final String res = response.body;
      final int statusCode = response.statusCode;
      print("StatusCode $statusCode");
      if (statusCode < 200 || statusCode > 400) {
        throw Exception("Error while fetching data");
      }
      // print('$url api response: $res');
      return _decoder.convert(res);
    });
  }

  Future<dynamic> post(Uri url, {Map<String, String>? header, body, encoding}) {
    return http
        .post(url, headers: header, body: body, encoding: encoding)
        .then((http.Response response) {
      final String res = response.body;
      final int statusCode = response.statusCode;
      print("statusCode ${response.statusCode}");

      if (statusCode < 200 || statusCode > 400) {
        //throw new Exception("Error while fetching data");
        if (statusCode == 403) {
          return _decoder.convert(res);
        } else if (statusCode == 500) {
          showToast("Internal Server Error");
          return "Internal Server Error";
        }
        // else if (statusCode == 401) {
        //   showToast("Something Went Wrong");
        //   return "Something Went Wrong";
        // }
      }
      // print('$url api response: $res');
      return _decoder.convert(res);
    });
  }

  Future<dynamic> multipartProdecudre(
      Uri url, String userId, String sessionToken, File file) async {
    //for multipartrequest
    var request = http.MultipartRequest('POST', url);

    //for token
    //request.headers.addAll({"Authorization": "Bearer token"});

    request.fields.addAll({
      'user_id': userId,
      'session_token': sessionToken,
    });
    //for image and videos and files

    request.files.add(
        await http.MultipartFile.fromPath("profile_image", file.absolute.path));

    //for completeing the request
    var response = await request.send();

    //for getting and decoding the response into json format
    var responsed = await http.Response.fromStream(response);
    final String responseData = responsed.body;

    if (response.statusCode == 200) {
      print("SUCCESS");
      print(responseData);
      return _decoder.convert(responseData);
    } else {
      print("ERROR");
      return "Error";
    }
  }
}
