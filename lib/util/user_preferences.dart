
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'loader.dart';

class UserPreferences {
  static SharedPreferences? _sharedPreferences;
  static Future init() async =>
      _sharedPreferences = await SharedPreferences.getInstance();

  static Future setUserName(String userName) async =>
      await _sharedPreferences!.setString(SP_API_TOKEN, userName);
  static String? getUserName() => _sharedPreferences!.getString(SP_API_TOKEN);

  static Future setUserModelData(LoginCallBackModelOTP users) async =>
      await _sharedPreferences!.setString('UserModel', json.encode(users));
  static String? getUserModelData() =>
      _sharedPreferences!.getString('UserModel');

  static Future setUserLogin(bool isLogin) async =>
      await _sharedPreferences!.setBool('isLogin', isLogin);

  static bool? getUserLogin() => _sharedPreferences!.getBool('isLogin');

  //For Teacher
//static Future setIsTeacher (bool isTeacher)  =>
//     _sharedPreferences!.setBool(SP_isTeacher, isTeacher);
//  static bool ? getIsTeacher() => _sharedPreferences!.getBool(SP_isTeacher);

  static Future setIsTeacher(bool isTeacher) async =>
      await _sharedPreferences!.setBool('isTeacher', isTeacher);

  static bool? getIsTeacher() => _sharedPreferences!.getBool('isTeacher');

  static Future setDeviceData(Data data) async =>
      await _sharedPreferences!.setString('DeviceUpdate', json.encode(data));

  static String? getDeviceData() =>
      _sharedPreferences!.getString('DeviceUpdate');

  static Future setDeviceId(String deviceId) async =>
      await _sharedPreferences!.setString(SP_DEVICE_ID, deviceId);
  static String? getDeviceId() => _sharedPreferences!.getString(SP_DEVICE_ID);

  static Future setRememberMe(bool rememberMe) async =>
      await _sharedPreferences!.setBool(SP_REMEMBERME, rememberMe);
  static bool? getRememberMe() => _sharedPreferences!.getBool(SP_REMEMBERME);
}

class LoginCallBackModelOTP {
  LoginCallBackModelOTP({
    required this.success,
    required this.data,
    required this.message,
  });

  bool success;
  Data data;
  String message;

  factory LoginCallBackModelOTP.fromJson(Map<String, dynamic> json) =>
      LoginCallBackModelOTP(
        success: json["success"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
        "message": message,
      };
}

class Data {
  Data({
    required this.id,
    required this.name,
    required this.userId,
    required this.email,
    required this.phone,
    required this.password,
    required this.dob,
    required this.state,
    required this.city,
    required this.address,
    required this.profile_pic,
    required this.otp,
    required this.userSessionToken,
    required this.createdAt,
    required this.age,
  });

  int id;
  String name;
  String userId;
  String email;
  String phone;
  String password;
  String dob;
  String state;
  String city;
  String address;
  String profile_pic;
  int otp;
  String userSessionToken;
  DateTime createdAt;
  int age;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        userId: json["user_id"] ?? '',
        email: json["email"] ?? '',
        phone: json["phone"] ?? '',
        password: json["password"],
        dob: json["dob"] ?? '',
        state: json["state"] ?? '',
        city: json["city"] ?? '',
        address: json["address"] ?? '',
        profile_pic: json["profile_pic"] ?? '',
        otp: json["otp"] ?? 0,
        userSessionToken: json["user_session_token"] ?? '',
        createdAt: DateTime.parse(json["created_at"] ?? ''),
        age: json["age"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "user_id": userId,
        "email": email,
        "phone": phone,
        "password": password,
        "dob": dob,
        "city": city,
        "state": state,
        "address": address,
        "profile_pic": profile_pic,
        "otp": otp,
        "age": age,
        "user_session_token": userSessionToken,
        "created_at": createdAt.toIso8601String(),
      };
}
