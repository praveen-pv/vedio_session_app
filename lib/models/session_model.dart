class SessionModel {
  final String id;
  final String title;
  final String time;
  final String status;
  final int duration;

  SessionModel({
    required this.id,
    required this.title,
    required this.time,
    required this.status,
    required this.duration,
  });

  factory SessionModel.fromFirestore(String id, Map<String, dynamic> data) {
    return SessionModel(
      id: id,
      title: data['title'] ?? '',
      time: data['startTime'] ?? '',
      status: (data['status'] ?? 'upcoming').toString().toLowerCase(),
      duration: data['duration'] ?? 0,
    );
  }

}
