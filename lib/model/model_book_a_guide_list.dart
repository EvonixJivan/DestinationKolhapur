class BookAGuideCallBack{
  String ? result;


  List<BookAGuideList> data = List.empty(growable: true);
  BookAGuideCallBack(this.result, this.data);

  BookAGuideCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => BookAGuideList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class BookAGuideList{

  var language;
  var id;
  var name;
  var language_id;
  var status;
  var created_at;
  var updated_at;
  var gender;
  var contact_no;
  var email;
  var address;
  var dob;
  var profile_pic;
  var path;

  BookAGuideList(
      this.id,
      this.language,
      this.name,
      this.language_id,
      this.status,
      this.created_at,
      this.updated_at,
      this.gender,
      this.contact_no,
      this.email,
      this.address,
      this.dob,
      this.profile_pic,
      this.path,
      );

  BookAGuideList.fromJson(Map<String, dynamic> json){
    id =  json["id"];
    language = json["language"];
    name = json["name"];
    language_id = json["language_id"];
    status = json["status"];
    created_at = json['created_at'];
    updated_at = json["updated_at"];
    gender = json["gender"];
    contact_no = json["contact_no"];
    email = json["email"];
    address = json["address"];
    dob = json["dob"];
    profile_pic = json["profile_pic"];
    path = json["path"];

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['language'] = language;
    data['name'] = name;
    data['language_id'] = language_id;
    data['status'] = status;
    data['created_at'] = created_at;
    data['updated_at'] = updated_at;
    data['gender'] = gender;
    data['contact_no'] = contact_no;
    data['email'] = email;
    data['address'] = address;
    data['dob'] = dob;
    data['profile_pic'] = profile_pic;
    data['path'] = path;
    return data;
  }

}
