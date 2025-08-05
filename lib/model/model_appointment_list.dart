
class AppointmentCallBack{
  String ? result;
  List<BannerModel> appointment_list = List.empty(growable: true);

  AppointmentCallBack(this.result, this.appointment_list);
  AppointmentCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];
    var temp = json['data'] as List;
    appointment_list = temp.map((e) => BannerModel.fromJson(e)).toList();
  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = appointment_list;
    return data;
  }
}


class BannerModel {
  var id ;
  var text;
  var description;
  var knowmore;
  var photo;
  var path;
  var current_event_pdf;

  BannerModel({this.id, this.knowmore,
    this.text,this.path,this.photo, this.description,this.current_event_pdf});

  factory BannerModel.fromJson(Map<String, dynamic> jsonCourseCategory){
    return BannerModel(
      id : jsonCourseCategory['id'] ?? '',
      text : jsonCourseCategory['text'] ?? '',
      description : jsonCourseCategory['description'] ?? '',
      knowmore: jsonCourseCategory['knowmore'] ?? '',
      photo: jsonCourseCategory['photo'] ?? '',
      path: jsonCourseCategory['path'] ?? '',
      current_event_pdf: jsonCourseCategory['current_event_pdf'] ?? '',

    );
  }

}
