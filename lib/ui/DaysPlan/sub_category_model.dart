class SubCatBaseModel {
    List<SubCatData>? data;
    String result;

    SubCatBaseModel({required this.data, required this.result});

    factory SubCatBaseModel.fromJson(Map<String, dynamic> json) {
        return SubCatBaseModel(
            data: json['data'] != null ? (json['data'] as
            List).map((i) => SubCatData.fromJson(i)).toList() : null,
            result: json['result'],
        );
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['result'] = result;
        if (this.data != null) {
            data['data'] = this.data!.map((v) => v.toJson()).toList();
        }
        return data;
    }
}

class SubCatData {
    String color_code;
    int id;
    String logo;
    String path;
    int status;
    List<SubCat>? sub_cat;
    String title;

    SubCatData({required this.color_code, required this.id, required this.logo, required this.path,
        required this.status, required this.sub_cat, required this.title});

    factory SubCatData.fromJson(Map<String, dynamic> json) {
        return SubCatData(
            color_code: json['color_code']??'',
            id: json['id']??0,
            logo: json['logo']??'',
            path: json['path']??'',
            status: json['status']??0,
            sub_cat: json['sub_cat'] != null ? (json['sub_cat'] as List).map((i) => SubCat.fromJson(i)).toList() : null,
            title: json['title']??'',
        );
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['color_code'] = color_code;
        data['id'] = id;
        data['logo'] = logo;
        data['path'] = path;
        data['status'] = status;
        data['title'] = title;
        if (sub_cat != null) {
            data['sub_cat'] = sub_cat!.map((v) => v.toJson()).toList();
        }
        return data;
    }
}

class SubCat {
    int id;
    String title;

    SubCat({required this.id, required this.title});

    factory SubCat.fromJson(Map<String, dynamic> json) {
        return SubCat(
            id: json['id']??0,
            title: json['title']??'',
        );
    }

    get isCheck => null;

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['id'] = id;
        data['title'] = title;
        return data;
    }
}