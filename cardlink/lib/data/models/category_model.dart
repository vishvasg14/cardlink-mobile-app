class CategoryModel {
  final String id;
  final String name;
  final String? icon;
  final String? color;
  final int cardCount;
  final DateTime createdAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.icon,
    this.color,
    this.cardCount = 0,
    required this.createdAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: _toString(json['id'] ?? json['_id'] ?? ''),
      name: _toString(json['name'] ?? ''),
      icon: _toString(json['icon']),
      color: _toString(json['color']),
      cardCount: _toInt(json['cardCount'] ?? json['card_count'] ?? 0),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'].toString())
          : DateTime.now(),
    );
  }

  static String _toString(dynamic value) {
    if (value == null) return '';
    return value.toString();
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'cardCount': cardCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
