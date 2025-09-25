class ResponseModel {
  int? status;
  dynamic message;

  ResponseModel({this.status, required this.message});

  factory ResponseModel.fromJson(dynamic json) {
    return ResponseModel(
      status: json['status'] != null ? json['status'] : null,

      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {if (status != null) 'status': status, 'message': message};
  }
}
