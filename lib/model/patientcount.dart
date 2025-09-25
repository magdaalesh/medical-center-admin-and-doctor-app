class CountResponse {
  final int status;
  final Data data;
  final String message;

  CountResponse({required this.status, required this.data, required this.message});

  factory CountResponse.fromJson(Map<String, dynamic> json) => CountResponse(
        status: json['status'] as int,
        data: Data.fromJson(json['data'] as Map<String, dynamic>),
        message: json['message'] as String,
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'data': data.toJson(),
        'message': message,
      };
}

class Data {
  final int count;

  Data({required this.count});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        count: json['count'] as int,
      );

  Map<String, dynamic> toJson() => {
        'count': count,
      };
}
