class PatientResponse {
  final int status;
  final List<Patient> data;
  final String message;

  PatientResponse({
    required this.status,
    required this.data,
    required this.message,
  });

  factory PatientResponse.fromJson(Map<String, dynamic> json) {
    return PatientResponse(
      status: json['status'],
      data: (json['data'] as List)
          .map((e) => Patient.fromJson(e))
          .toList(),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data.map((e) => e.toJson()).toList(),
      'message': message,
    };
  }
}

class Patient {
  final int id;
  final String patientName;

  Patient({
    required this.id,
    required this.patientName,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'],
      patientName: json['patient_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_name': patientName,
    };
  }
}
