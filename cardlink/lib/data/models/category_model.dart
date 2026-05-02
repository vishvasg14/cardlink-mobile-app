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
      id: json['id'] ?? json['_id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'],
      color: json['color'],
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
      'icon': icon,
      'color': color,
      'cardCount': cardCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
