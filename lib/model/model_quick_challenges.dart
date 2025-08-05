class QuickChallengesCallBack{
  String ? result;


  List<QuckChallengesList> data = List.empty(growable: true);
  QuickChallengesCallBack(this.result, this.data);

  QuickChallengesCallBack.fromJson(Map<String, dynamic> json){
    result = json['result'];

    var temp = json['data'] as List;
    data = temp.map((e) => QuckChallengesList.fromJson(e)).toList();

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['result'] = result;
    data['data'] = this.data;
    return data;
  }
}

class QuckChallengesList{

  var id;
  var title;
  var question;
  var answer;
  var status;
  var created_at;
  var updated_at;

  QuckChallengesList(

      this.id,
      this.title,
      this.question,
      this.answer,
      this.status,
      this.created_at,
      this.updated_at,

      );


  QuckChallengesList.fromJson(Map<String, dynamic> json){
    id =  json["id"];
    title = json["title"];
    question = json["question"];
    answer = json["answer"];
    status = json["status"];
    created_at = json['created_at'];
    updated_at = json["updated_at"];

  }
  Map<String, dynamic> toJson(){
    final Map<String, dynamic>  data= <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['question'] = question;
    data['answer'] = answer;
    data['status'] = status;
    data['created_at'] = created_at;
    data['updated_at'] = updated_at;

    return data;
  }

}
