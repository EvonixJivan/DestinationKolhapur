class HomeChefCallBack{
  String ? result;


  List<HomeChefList> data = List.empty(growable: true);
  HomeChefCallBack(this.result, this.data);

  HomeChefCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => HomeChefList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class HomeChefList{


  var id;
  var name;
  var items_list;
  var status;
  var created_at;
  var updated_at;
  var contact_no;
  var address;

  HomeChefList(

      this.id,
      this.name,
      this.items_list,
      this.status,
      this.created_at,
      this.updated_at,
      this.contact_no,
      this.address,

      );


  HomeChefList.fromJson(Map<String, dynamic> json){
    id =  json["id"];
    name = json["name"];
    items_list = json["items_list"];
    status = json["status"];
    created_at = json['created_at'];
    updated_at = json["updated_at"];
    contact_no = json["contact_no"];
    address = json["address"];

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['items_list'] = items_list;
    data['status'] = status;
    data['created_at'] = created_at;
    data['updated_at'] = updated_at;
    data['contact_no'] = contact_no;
    data['address'] = address;



    return data;
  }

}
