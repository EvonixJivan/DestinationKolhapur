class CurrentEventsCallBackModel{
  String ? result;


  List<CurrentEventsList> data = List.empty(growable: true);
  CurrentEventsCallBackModel(this.result, this.data);

  CurrentEventsCallBackModel.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => CurrentEventsList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class CurrentEventsList{
  var image;
  var id;
  var pdf;
  var status;
  var created_at;
  var updated_at;

  CurrentEventsList(
      this.image,
      this.id,
      this.pdf,
      this.status,
      this.created_at,
      this.updated_at,
      );

  CurrentEventsList.fromJson(Map<String, dynamic> json){
    image = json["image"];
    id = json["id"];
    pdf = json["pdf"];
    status = json["status"];
    created_at = json["created_at"];
    updated_at = json["updated_at"];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['image'] = image;
    data['id'] = id;
    data['pdf'] = pdf;
    data['status'] = status;
    data['created_at'] = created_at;
    data['updated_at'] = updated_at;
    return data;
  }

}
