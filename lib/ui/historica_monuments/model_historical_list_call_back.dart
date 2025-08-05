class HistoricalListCallNewBack {
  List<DataNew>? data;
  String result;

  HistoricalListCallNewBack({required this.data, required this.result});

  factory HistoricalListCallNewBack.fromJson(Map<String, dynamic> json) {
    return HistoricalListCallNewBack(
      data: json['data'] != null
          ? (json['data'] as List).map((i) => DataNew.fromJson(i)).toList()
          : null,
      result: json['result'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataNew {
  String cat_name;
  String description;
  String map_url;
  String apple_url;
  List<MasterImageNew>? master_images;
  String title;
  String cat_logo;
  String cat_color_logo;
  String cat_logo_path;

  DataNew({
    required this.description,
    required this.cat_name,
    required this.map_url,
    required this.apple_url,
    required this.master_images,
    required this.title,
    required this.cat_logo,
    required this.cat_color_logo,
    required this.cat_logo_path,
  });

  factory DataNew.fromJson(Map<String, dynamic> json) {
    return DataNew(
      cat_name: json['cat_name'],
      description: json['description'],
      map_url: json['map_url'],
      apple_url: json['apple_url'],
      master_images: json['master_images'] != null
          ? (json['master_images'] as List)
              .map((i) => MasterImageNew.fromJson(i))
              .toList()
          : null,
      title: json['title'],
      cat_logo: json['cat_logo'],
      cat_color_logo: json['cat_color_logo'],
      cat_logo_path: json['cat_logo_path'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cat_name'] = cat_name;
    data['description'] = description;
    data['map_url'] = map_url;
    data['apple_url'] = apple_url;
    data['title'] = title;
    data['cat_logo'] = cat_logo;
    data['cat_color_logo'] = cat_color_logo;
    data['cat_logo_path'] = cat_logo_path;
    if (master_images != null) {
      data['master_images'] =
          master_images?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MasterImageNew {
  String image;
  String path;

  MasterImageNew({required this.image, required this.path});

  factory MasterImageNew.fromJson(Map<String, dynamic> json) {
    return MasterImageNew(
      image: json['image'],
      path: json['path'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['path'] = path;
    return data;
  }
}
