import 'dart:convert';


LoginCallBackModelOTP welcomeFromJson(String str) => LoginCallBackModelOTP.fromJson(json.decode(str));

String welcomeToJson(LoginCallBackModelOTP data) => json.encode(data.toJson());

class LoginCallBackModelOTP {
  LoginCallBackModelOTP({
    required this.success,
    required this.data,
    required this.message,
  });

  bool success;
  Data data;
  String message;

  factory LoginCallBackModelOTP.fromJson(Map<String, dynamic> json) => LoginCallBackModelOTP(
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
    required this.city,
    required this.address,
    required this.otp,
    required this.userSessionToken,
    required this.createdAt,
  });

  int id;
  String name;
  String userId;
  String email;
  String phone;
  String password;
  String dob;
  String city;
  String address;
  int otp;
  String userSessionToken;
  DateTime createdAt;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    name: json["name"],
    userId: json["user_id"],
    email: json["email"],
    phone: json["phone"],
    password: json["password"],
    dob: json["dob"],
    city: json["city"],
    address: json["address"],
    otp: json["otp"],
    userSessionToken: json["user_session_token"],
    createdAt: DateTime.parse(json["created_at"]),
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
    "address": address,
    "otp": otp,
    "user_session_token": userSessionToken,
    "created_at": createdAt.toIso8601String(),
  };
}
