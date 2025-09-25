class User {
  final int id;
  final String name;
  final String email;
  final String role;
  var phone;
  var clinicId;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.phone,
    required this.clinicId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      phone: json['phone'],
      clinicId: json['clinic_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'phone': phone,
      'clinic_id': clinicId,
    };
  }
}

class PendingUsersResponse {
  final int status;
  final List<User> data;
  final String message;

  PendingUsersResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory PendingUsersResponse.fromJson(Map<String, dynamic> json) {
    final List<User> users = (json['data'] as List)
        .map((item) => User.fromJson(item))
        .toList();

    return PendingUsersResponse(
      status: json['status'],
      data: users,
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data.map((u) => u.toJson()).toList(),
      'message': message,
    };
  }
}
