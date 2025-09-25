class MedicalRecordResponse {
  final int status;
  final MedicalRecordData? data;
  final String? message;

  MedicalRecordResponse({required this.status, this.data, this.message});

  factory MedicalRecordResponse.fromJson(Map<String, dynamic> json) {
    return MedicalRecordResponse(
      status: json['status'] is int
          ? json['status'] as int
          : int.parse(json['status'].toString()),
      data: json['data'] != null
          ? MedicalRecordData.fromJson(json['data'])
          : null,
      message: json['message'] as String?,
    );
  }
}

class MedicalRecordData {
  final int id;
  final String? permanentDiseases;
  final String? permanentDrugs;
  final String? previousSurgeries;
  final int? age;
  final String? gender;
  final String? prescriptions;
  final String? medical_diagnosis;

  MedicalRecordData({
    required this.id,
    this.permanentDiseases,
    this.permanentDrugs,
    this.previousSurgeries,
    this.age,
    this.gender,
    this.prescriptions,
    this.medical_diagnosis
  });

  factory MedicalRecordData.fromJson(Map<String, dynamic> json) {
    return MedicalRecordData(
      id: json['id'] ?? 0,
      permanentDiseases: json['permanent_diseases'],
      permanentDrugs: json['permanent_drugs'],
      previousSurgeries: json['previous_surgeries'],
      age: json['age'],
      gender: json['gender'],
      prescriptions: json['prescriptions'],
      medical_diagnosis: json['medical_diagnosis']??""
    );
  }

  factory MedicalRecordData.empty() {
    return MedicalRecordData(id: 0);
  }
}
