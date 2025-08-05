
class ModelCustomizedPlan {
    List<DataCustomizedNew>? data;
    String result;
    String total_places;
    String total_trip_time;
    String total_distance;
    String download_pdf;

    ModelCustomizedPlan({required this.download_pdf, required this.data, required this.result,
        required this.total_distance,required this.total_places,required this.total_trip_time});

    factory ModelCustomizedPlan.fromJson(Map<String, dynamic> json) {
        return ModelCustomizedPlan(
            data: json['data'] != null ? (json['data'] as List).map((i) =>
                DataCustomizedNew.fromJson(i)).toList() : null,
            result: json['result'],
            total_places: json['total_places']??'',
            total_trip_time: json['total_trip_time']??'',
            total_distance: json['total_distance']??'',
            download_pdf: json['download_pdf']??'',
        );
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['result'] = result;
        data['total_distance'] = total_distance;
        data['total_places'] = total_places;
        data['total_trip_time'] = total_trip_time;
        data['download_pdf'] = download_pdf;
        if (this.data != null) {
            data['data'] = this.data!.map((v) => v.toJson()).toList();
        }
        return data;
    }
}

class DataCustomizedNew {
    String description;
    String latitude;
    String longitude;
    String map_url;
    List<CustomizedMasterImageNew>? master_images;
    int no_of_places_covered;
    Object phone;
    int status;
    String title;

    DataCustomizedNew({required this.description, required this.latitude,
        required this.longitude, required this.map_url, required this.master_images,
        required this.no_of_places_covered, required this.phone, required this.status,
        required this.title});

    factory DataCustomizedNew.fromJson(Map<String, dynamic> json) {
        return DataCustomizedNew(
            description: json['description'],
            latitude: json['latitude'],
            longitude: json['longitude'],
            map_url: json['map_url'],
            master_images: json['master_images'] != null ? (json['master_images'] as List).map((i) => CustomizedMasterImageNew.fromJson(i)).toList() : null,
            no_of_places_covered: json['no_of_places_covered'],
            phone: json['phone']??'',
            status: json['status'],
            title: json['title'],
        );
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> data = <String, dynamic>{};
        data['description'] = description;
        data['latitude'] = latitude;
        data['longitude'] = longitude;
        data['map_url'] = map_url;
        data['no_of_places_covered'] = no_of_places_covered;
        data['status'] = status;
        data['title'] = title;
        if (master_images != null) {
            data['master_images'] = master_images?.map((v) => v.toJson()).toList();
        }
          data['phone'] = phone;
              return data;
    }


}

class CustomizedMasterImageNew {
    String image;
    String path;

    CustomizedMasterImageNew({required this.image, required this.path});

    factory CustomizedMasterImageNew.fromJson(Map<String, dynamic> json) {
        return CustomizedMasterImageNew(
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