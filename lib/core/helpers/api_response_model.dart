import 'dart:convert';

class ApiResponseModel {
    final String? message;
    final dynamic data;
    final bool? status;

    ApiResponseModel({
        this.message,
        this.data,
        this.status,
    });

    factory ApiResponseModel.fromRawJson(String str) => ApiResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ApiResponseModel.fromJson(Map<String, dynamic> json) => ApiResponseModel(
        message: json["message"],
        data: json["data"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "data": data,
        "status": status,
    };
}

class Data {
    Data();

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
    );

    Map<String, dynamic> toJson() => {
    };
}


