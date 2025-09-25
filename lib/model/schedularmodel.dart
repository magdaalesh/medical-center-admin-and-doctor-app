class DoctorAppointmentsResponse {
  final int status;
  final List<DayAppointments> data;
  final String? message;

  DoctorAppointmentsResponse({
    required this.status,
    required this.data,
    this.message,
  });

  factory DoctorAppointmentsResponse.fromJson(Map<String, dynamic> json) {
    return DoctorAppointmentsResponse(
      status: json['status'] is int ? json['status'] : int.parse(json['status'].toString()),
      data: json['data'] != null
          ? List<DayAppointments>.from(
              (json['data'] as List).map((x) => DayAppointments.fromJson(x)))
          : [],
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'data': data.map((x) => x.toJson()).toList(),
        'message': message,
      };
}

class DayAppointments {
  final String? day;
  final String? date;
  final List<Appointment> appointments;

  DayAppointments({
    this.day,
    this.date,
    required this.appointments,
  });

  factory DayAppointments.fromJson(Map<String, dynamic> json) {
    return DayAppointments(
      day: json['day'] as String?,
      date: json['date'] as String?,
      appointments: json['appointments'] != null
          ? List<Appointment>.from(
              (json['appointments'] as List).map((x) => Appointment.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'day': day,
        'date': date,
        'appointments': appointments.map((x) => x.toJson()).toList(),
      };
}

class Appointment {
  final int id;
  final String? time;
  final int? duration;

  Appointment({
    required this.id,
    this.time,
    this.duration,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      time: json['time'] as String?,
      duration: json['duration'] is int
          ? json['duration']
          : (json['duration'] != null ? int.tryParse(json['duration'].toString()) : null),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'time': time,
        'duration': duration,
      };
}
