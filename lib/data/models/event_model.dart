class Event {
  final String id;
  final String title;
  final String dateTime;
  final String location;
  final int guests;
  final String status;
  final bool isEnCurso;

  const Event({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.location,
    required this.guests,
    required this.status,
    required this.isEnCurso,
  });
}