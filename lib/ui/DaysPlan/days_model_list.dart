class DaysModelList {
    List<DaysList>? data;
    String result;

    DaysModelList({required this.data, required this.result});

    factory DaysModelList.fromJson(Map<String, dynamic> json) {
        return DaysModelList(
            data: json['data'] != null ? (json['data'] as List).map((i) => DaysList.fromJson(i)).toList() : null,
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

class DaysList {
    int id;
    String name;

    DaysList({required this.id, required this.name});

    factory DaysList.fromJson(Map<String, dynamic> json) {
        return DaysList(
            id: json['id'], 
            name: json['name'], 
        );
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['id'] = id;
        data['name'] = name;
        return data;
    }
}