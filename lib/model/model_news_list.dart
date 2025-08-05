
class NewsListCallBack{
  String ? result;


  List<NewsList> data = List.empty(growable: true);
  NewsListCallBack(this.result, this.data);

  NewsListCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => NewsList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class NewsList{


  var id;
  var title;
  var sub_title;
  var description;
  var image;
  var path;
  var status;
  var created_at;
  var updated_at;

  NewsList(

      this.id,
      this.title,
      this.sub_title,
      this.description,
      this.image,
      this.path,
      this.status,
      this.created_at,
      this.updated_at,
      );

  NewsList.fromJson(Map<String, dynamic> json){
    id = json["id"];
    title = json["title"];
    sub_title = json["sub_title"];
    description = json["description"];
    image = json["image"];
    path = json["path"];
    status = json["status"];
    created_at = json["created_at"];
    updated_at = json["updated_at"];
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['sub_title'] = sub_title;
    data['description'] = description;
    data['image'] = image;
    data['path'] = path;
    data['status'] = status;
    data['created_at'] = created_at;
    data['updated_at'] = updated_at;
    return data;
  }

}
