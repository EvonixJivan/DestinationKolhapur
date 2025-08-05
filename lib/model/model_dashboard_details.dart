/*

class ModelDashboardDetailsCallBack {

  var result;
  List<BannerModel> _appointmentlistdata = List.empty(growable: true);

  ModelDashboardDetailsCallBack({this.result});
  ModelDashboardDetailsCallBack.fromJson(Map<String, dynamic> jsonDashboard){
    result = jsonDashboard['result'];
  }

}
class BannerModel {
  var id ;
  var text;
  var knowmore;
  var photo;
  var path;

  BannerModel({this.id, this.knowmore,
    this.text,this.path,this.photo});

  factory BannerModel.fromJson(Map<String, dynamic> jsonCourseCategory){
    return BannerModel(
      id : jsonCourseCategory['id'],
      text : jsonCourseCategory['text'],
      knowmore: jsonCourseCategory['knowmore'],
      photo: jsonCourseCategory['photo'],
      path: jsonCourseCategory['path'],

    );
  }

}
*/
