

class ModelListCallBack{
  String ? result;

  List<StateList> data = List.empty(growable: true);
  ModelListCallBack(this.result, this.data);

  ModelListCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => StateList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class StateList{

  var id;
  var name;
  var country_id;

  StateList(
      this.id,
      this.name,
      this.country_id,
      );
  StateList.fromJson(Map<String, dynamic> json){
    id = json['id'];
    name = json['name'];
    country_id = json['country_id'];

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['country_id'] = country_id;
    return data;
  }

}
