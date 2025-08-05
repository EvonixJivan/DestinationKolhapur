class GoogleMaplatLngCallback{
  String ? result;


  List<GoogleMaplatLngList> data = List.empty(growable: true);
  GoogleMaplatLngCallback(this.result, this.data);

  GoogleMaplatLngCallback.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => GoogleMaplatLngList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class GoogleMaplatLngList{

  var title;
  var id;
  var lat;
  var lon;


  GoogleMaplatLngList(
      this.title,
      this.id,
      this.lat,
      this.lon,
  
      );

  GoogleMaplatLngList.fromJson(Map<String, dynamic> json){
      title = json['title'];
    id = json['id'];
     lat = json['latitude'];
    lon = json['longitude'];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
     data['title'] = title;
    data['id'] = id;
  data['latitude'] = lat;
    data['longitude'] = lon;
    return data;
  }

}
