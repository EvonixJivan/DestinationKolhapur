class SelectedLanguagesCallBack{
  String ? result;


  List<SelectedLanguagesList> data = List.empty(growable: true);
  SelectedLanguagesCallBack(this.result, this.data);

  SelectedLanguagesCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => SelectedLanguagesList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class SelectedLanguagesList{
  var name;
  var id;
  var status;

  SelectedLanguagesList(
      this.name,
      this.id,
      this.status,
      );

  SelectedLanguagesList.fromJson(Map<String, dynamic> json){
    name = json["name"];
    id = json["id"];
    status = json["status"];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['name'] = name;
    data['id'] = id;
    data['status'] = status;
    return data;
  }

}
