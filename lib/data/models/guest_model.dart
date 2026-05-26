class Guest {
  final String id;
  final String name;
  final String table;
  final String group;
  final int companions;
  final bool hasCheckedIn;
  final String? checkInTime;

  Guest({
    required this.id,
    required this.name,
    required this.table,
    required this.group,
    required this.companions,
    required this.hasCheckedIn,
    this.checkInTime,
  });
}