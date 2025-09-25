class UserResponse {
  final int status;
  final UserData? data;
  final dynamic message;

  UserResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      status: json['status'],
      data: json['data'] != null && json['data'].isNotEmpty
          ? UserData.fromJson(json['data'])
          : null, // إذا البيانات فارغة، اجعلها null
      message: json['message'],
    );
  }
}

class UserData {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? emailVerifiedAt;
  final String createdAt;
  final String updatedAt;
  final List<Role> roles;

  final String token;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.roles,

    required this.token,
  });
  factory UserData.empty() {
    return UserData(
      id: 0,
      name: '',
      email: '',
      phone: '',
      emailVerifiedAt: null,
      createdAt: '',
      updatedAt: '',
      roles: [],
      token: '',
    );
  }

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      roles: (json['roles'] as List).map((e) => Role.fromJson(e)).toList(),

      token: json['token'],
    );
  }
}

class Role {
  final int id;
  final String name;

  final String createdAt;
  final String updatedAt;

  Role({
    required this.id,
    required this.name,

    required this.createdAt,
    required this.updatedAt,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      name: json['name'],

      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class veryfycode {
  final int State;
  var data;
  final String mass;

  veryfycode({required this.State, required this.mass, this.data});
  factory veryfycode.fromJson(Map<String, dynamic> json) {
    return veryfycode(
      State: json['status'],
      mass: json['message'],
      data: ['data'],
    );
  }
}
