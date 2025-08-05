class MaxCountModel {
    int maxcount;
    String result;

    MaxCountModel({required this.maxcount, required this.result});

    factory MaxCountModel.fromJson(Map<String, dynamic> json) {
        return MaxCountModel(
            maxcount: json['maxcount'],
            result: json['result'],
        );
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['maxcount'] = maxcount;
        data['result'] = result;
        return data;
    }
}