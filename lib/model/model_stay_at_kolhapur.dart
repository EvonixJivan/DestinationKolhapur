class ReastuarantListCallBack {
  String? result;

  List<ReastuarantList> data = List.empty(growable: true);
  ReastuarantListCallBack(this.result, this.data);

  ReastuarantListCallBack.fromJson(Map<String, dynamic> json) {
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => ReastuarantList.fromJson(e)).toList();
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class ReastuarantList {
  var id;
  var name;
  var code;
  var phone;
  var website;
  var email;
  var logo_url;

  ReastuarantList(this.id, this.name, this.code, this.phone, this.website,
      this.email, this.logo_url);

  ReastuarantList.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    code = json["code"];
    phone = json["phone"];
    website = json['website'];
    email = json["email"];
    logo_url = json["logo_url"];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name ?? '';
    data['code'] = code ?? '';
    data['phone'] = phone ?? '';
    data['website'] = website ?? '';
    data['email'] = email ?? '';
    data['logo_url'] = logo_url ?? '';

    return data;
  }
}
