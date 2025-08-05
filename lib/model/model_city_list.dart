

class CityListCallBack{
  String ? result;

  List<CityList> data = List.empty(growable: true);
  CityListCallBack(this.result, this.data);

  CityListCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => CityList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class CityList{
  var id;
  var name;
  var state_id;

  CityList(
      this.id,
      this.name,
      this.state_id,
      );
  CityList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    state_id = json['state_id'];

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['state_id'] = state_id;
    return data;
  }

}
