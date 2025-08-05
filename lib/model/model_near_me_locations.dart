class NearMeLocationsCallBack {
  String? result;

  List<NearMeLocations> data = List.empty(growable: true);
  NearMeLocationsCallBack(this.result, this.data);

  NearMeLocationsCallBack.fromJson(Map<String, dynamic> json) {
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => NearMeLocations.fromJson(e)).toList();
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class NearMeLocations {
  var id;
  var title;
  var latitude;
  var longitude;
  var distance;
  var img_icon;
  var category_id;
  var category_name;
  var byteData;

  NearMeLocations(this.id, this.title, this.latitude, this.longitude,
      this.distance, this.img_icon, this.category_id, this.category_name);

  NearMeLocations.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    latitude = json["latitude"];
    longitude = json["longitude"];
    distance = json["distance"];
    img_icon = json["img_icon"];
    category_id = json["category_id"];
    category_name = json["category_name"];
    byteData = '';
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['distance'] = distance;
    data['img_icon'] = img_icon;
    data['category_id'] = category_id;
    data['category_name'] = category_name;
    return data;
  }
}
