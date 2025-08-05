class WaysToTravelCallBack{
  String ? result;


   List<WaysToTravelList> data = List.empty(growable: true);
  WaysToTravelCallBack(this.result, this.data);

  WaysToTravelCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => WaysToTravelList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class WaysToTravelList{


  var id;
  var title;
  var description;
  var button_name;
  var status;
  var created_at;
  var updated_at;

  WaysToTravelList(

      this.id,
    this.title,
    this.description,
    this.button_name,
    this.status,
    this.created_at,
    this.updated_at,

      );


  WaysToTravelList.fromJson(Map<String, dynamic> json){
   id =  json["id"];
    title = json["title"];
    description = json["description"];
   button_name = json["button_name"];
    status = json["status"];
   created_at = json['created_at'];
   updated_at = json["updated_at"];

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['button_name'] = button_name;
    data['status'] = status;
    data['created_at'] = created_at;
    data['updated_at'] = updated_at;



    return data;
  }

}
