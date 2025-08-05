class GuideLanguagesCallBack{
  String ? result;


  List<GuideLanguagesList> languages = List.empty(growable: true);
  GuideLanguagesCallBack(this.result, this.languages);

  GuideLanguagesCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['languages'] as List;
    languages = temp.map((e) => GuideLanguagesList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['languages'] = languages;
    return data;
  }
}

class GuideLanguagesList{
  var name;

  GuideLanguagesList(
      this.name,
      );

  GuideLanguagesList.fromJson(Map<String, dynamic> json){
    name = json["name"];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['name'] = name;
    return data;
  }

}
