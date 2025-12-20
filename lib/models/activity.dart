class Activity {
  final String id;
  final String type;
  final String description;

  Activity({
    required this.id,
    required this.type,
    required this.description,
  });

  factory Activity.fromFirestore(String id, Map<String, dynamic> data) {
    return Activity(
      id: id,
      type: data['type'] ?? '',
      description: data['description'] ?? '',
    );
  }
}
