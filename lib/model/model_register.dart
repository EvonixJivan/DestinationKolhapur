
class RegisterCallBack{
  bool ? success;
  String ? message;
  String ? otp;
 // bool ? data;
  RegisterCallBack(this.success, this.message,this.otp);

  RegisterCallBack.fromJson(Map<String, dynamic> json){
    success = json['success'];
    message = json['message'];
    otp = json['otp'];
  //  data = json['data'];
  }

}


