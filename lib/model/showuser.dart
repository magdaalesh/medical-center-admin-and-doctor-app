class showalluser {
  final List<allUserData> data;
  final String message;

  showalluser({required this.data, required this.message});

  factory showalluser.fromJson(Map<String, dynamic> json) {
    return showalluser(
      data: (json['data'] as List).map((e) => allUserData.fromJson(e)).toList(),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'data': data.map((e) => e.toJson()).toList(), 'message': message};
  }
}

class allUserData {
  final String name;
  int id;
  int? userid;
  String? specialization;
  String? email;

  allUserData({
    required this.id,
    required this.name,
    this.userid,
    this.specialization,
    this.email,
  });

  factory allUserData.fromJson(Map<String, dynamic> json) {
    return allUserData(
      name: json['name'],
      id: json['id'],
      userid: json['user_id'],
      specialization: json['specialization'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'specialization': specialization, 'email': email};
  }
}
