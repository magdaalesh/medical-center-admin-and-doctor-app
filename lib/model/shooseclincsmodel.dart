class Shooseclincsmodel {
  final int id;
  final String name;

  Shooseclincsmodel({required this.id, required this.name});

  factory Shooseclincsmodel.fromJson(Map<String, dynamic> json) {
    return Shooseclincsmodel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

class ClinicsResponse {
  final int status;
  final List<Shooseclincsmodel> data;
  final String message;

  ClinicsResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory ClinicsResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> clinicsJson = json['data'] ?? [];
    final clinicsList = clinicsJson
        .map((e) => Shooseclincsmodel.fromJson(e))
        .toList();

    return ClinicsResponse(
      status: json['status'] ?? 0,
      data: clinicsList,
      message: json['message'] ?? '',
    );
  }
}
