import 'dart:convert';

HistoricalClassModel welcomeFromJson(String str) => HistoricalClassModel.fromJson(json.decode(str));

String welcomeToJson(HistoricalClassModel data) => json.encode(data.toJson());

class HistoricalClassModel {
  HistoricalClassModel({
    required this.result,
    required this.data,
  });

  String result;
  List<Datum> data;

  factory HistoricalClassModel.fromJson(Map<String, dynamic> json) => HistoricalClassModel(
    result: json["result"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "result": result,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  Datum({
    required this.dayMaintitle,
    required this.dayTitle,
    required this.title,
    required this.description,
    required this.masterImages,
  });

  String dayMaintitle;
  String dayTitle;
  String title;
  String description;
  List<MasterImage> masterImages;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    dayMaintitle: json["day_maintitle"],
    dayTitle: json["day_title"],
    title: json["title"],
    description: json["description"],
    masterImages: List<MasterImage>.from(json["master_images"].map((x) => MasterImage.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "day_maintitle": dayMaintitle,
    "day_title": dayTitle,
    "title": title,
    "description": description,
    "master_images": List<dynamic>.from(masterImages.map((x) => x.toJson())),
  };
}

class MasterImage {
  MasterImage({
    required this.image,
    required this.path,
  });

  String image;
  String path;

  factory MasterImage.fromJson(Map<String, dynamic> json) => MasterImage(
    image: json["image"],
    path: json["path"],
  );

  Map<String, dynamic> toJson() => {
    "image": image,
    "path": path,
  };
}
