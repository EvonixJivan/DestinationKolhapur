
class AppInfoModel {
  late String result;
  late Data data;
  AppInfoModel();
  // AppInfoModel(this.result, this.data);

  AppInfoModel.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    data = (json['data'] != null ? Data.fromJson(json['data']) : null)!;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;

    data['data'] = this.data.toJson();
      return data;
  }
}

class Data {
  var ios_app_version;
  var android_app_version;
  var android_app_url;
  var ios_app_url;
  var phone_no;
  var email;

  Data(this.ios_app_version, this.android_app_version, this.android_app_url,
      this.ios_app_url);
  Data.fromJson(Map<String, dynamic> json) {
    ios_app_version = json['ios_app_version'];
    android_app_version = json['android_app_version'];
    ios_app_url = json['ios_app_url'];
    android_app_url = json['android_app_url'];
    phone_no = json['phone_no'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ios_app_version'] = ios_app_version;
    data['android_app_version'] = android_app_version;
    data['android_app_url'] = android_app_url;
    data['ios_app_url'] = ios_app_url;
    data['phone_no'] = phone_no;
    data['email'] = email;

    return data;
  }
}
