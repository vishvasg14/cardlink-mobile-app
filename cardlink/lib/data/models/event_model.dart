class EventModel {
  final String id;
  final String name;
  final String? description;
  final DateTime? eventDate;
  final String? location;
  final int cardCount;
  final DateTime createdAt;

  EventModel({
    required this.id,
    required this.name,
    this.description,
    this.eventDate,
    this.location,
    this.cardCount = 0,
    required this.createdAt,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: _str(json['id'] ?? json['_id'] ?? ''),
      name: _str(json['name'] ?? ''),
      description: json['description']?.toString(),
      eventDate: _parseDate(json['eventDate']),
      location: json['location']?.toString(),
      cardCount: _int(json['cardCount'] ?? json['card_count'] ?? 0),
      createdAt: _parseDate(json['createdAt']) ?? DateTime.now(),
    );
  }

  static String _str(dynamic v) => v?.toString() ?? '';
  static int _int(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    return int.tryParse(v.toString()) ?? 0;
  }

  static DateTime? _parseDate(dynamic v) {
    if (v == null) return null;
    if (v is DateTime) return v;
    return DateTime.tryParse(v.toString());
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'eventDate': eventDate?.toIso8601String(),
      'location': location,
      'cardCount': cardCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
