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
      id: json['id'] ?? json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      eventDate: json['eventDate'] != null
          ? DateTime.parse(json['eventDate'])
          : null,
      location: json['location'],
      cardCount: json['cardCount'] ?? json['card_count'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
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
