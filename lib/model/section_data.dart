class DepartmentResponse {
  final int status;
  final List<Department> data;
  final String message;

  DepartmentResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory DepartmentResponse.fromJson(Map<String, dynamic> json) {
    return DepartmentResponse(
      status: json['status'],
      data: List<Department>.from(
        json['data'].map((x) => Department.fromJson(x)),
      ),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'data': List<dynamic>.from(data.map((x) => x.toJson())),
    'message': message,
  };
}

class Department {
  final int id;
  final String name;

  Department({required this.id, required this.name});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
