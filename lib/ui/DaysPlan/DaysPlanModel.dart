class DaysPlanModel {
  List<DataDaysPlan>? data;
  String result;
  String download_pdf;

  DaysPlanModel(
      {required this.data, required this.result, required this.download_pdf});

  factory DaysPlanModel.fromJson(Map<String, dynamic> json, String jivan) {
    print("G1---->$json");
    print("G1----json['download_pdf']>${json['download_pdf']}");
    print("G1---jivan->$jivan");

    return DaysPlanModel(
      data: json['data'] != null
          ? (json['data'] as List).map((i) => DataDaysPlan.fromJson(i)).toList()
          : null,
      result: json['result'],
      download_pdf: json['download_pdf'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    data['download_pdf'] = download_pdf;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataDaysPlan {
  int days_id;
  int id;
  String no_of_days_plan;
  List<OptionArray>? option_array;
  String options;
  int status;

  DataDaysPlan(
      {required this.days_id,
      required this.id,
      required this.no_of_days_plan,
      required this.option_array,
      required this.options,
      required this.status});

  factory DataDaysPlan.fromJson(Map<String, dynamic> json) {
    return DataDaysPlan(
      days_id: json['days_id'],
      id: json['id'],
      no_of_days_plan: json['no_of_days_plan'],
      option_array: json['option_array'] != null
          ? (json['option_array'] as List)
              .map((i) => OptionArray.fromJson(i))
              .toList()
          : null,
      options: json['options'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['days_id'] = days_id;
    data['id'] = id;
    data['no_of_days_plan'] = no_of_days_plan;
    data['options'] = options;
    data['status'] = status;
    if (option_array != null) {
      data['option_array'] = option_array?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OptionArray {
  String days;
  String description;
  List<DaysPlanImageModel>? image_array;
  String latitude;
  String longitude;
  String map_url;
  int master_id;
  String? phone;
  String title;
  String visit;

  OptionArray(
      {required this.days,
      required this.description,
      required this.image_array,
      required this.latitude,
      required this.longitude,
      required this.map_url,
      required this.master_id,
      this.phone,
      required this.title,
      required this.visit});

  factory OptionArray.fromJson(Map<String, dynamic> json) {
    return OptionArray(
      days: json['days'],
      description: json['description'],
      image_array: json['image_array'] != null
          ? (json['image_array'] as List)
              .map((i) => DaysPlanImageModel.fromJson(i))
              .toList()
          : null,
      latitude: json['latitude'],
      longitude: json['longitude'],
      map_url: json['map_url'],
      master_id: json['master_id'],
      phone: json['phone'],
      title: json['title'],
      visit: json['visit'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['days'] = days;
    data['description'] = description;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['map_url'] = map_url;
    data['master_id'] = master_id;
    data['title'] = title;
    data['visit'] = visit;
    if (image_array != null) {
      data['image_array'] = image_array?.map((v) => v.toJson()).toList();
    }
    if (phone != null) {
      data['phone'] = phone;
    }
    return data;
  }
}

class DaysPlanImageModel {
  String image;
  int master_id;
  String path;

  DaysPlanImageModel(
      {required this.image, required this.master_id, required this.path});

  factory DaysPlanImageModel.fromJson(Map<String, dynamic> json) {
    return DaysPlanImageModel(
      image: json['image'],
      master_id: json['master_id'],
      path: json['path'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['master_id'] = master_id;
    data['path'] = path;
    return data;
  }
}
