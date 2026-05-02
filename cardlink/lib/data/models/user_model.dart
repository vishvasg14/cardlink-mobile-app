class UserModel {
  final String id;
  final String email;
  final String fullName;
  final String? company;
  final String? role;
  final bool active;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.company,
    this.role,
    required this.active,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? json['_id'] ?? '',
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? json['full_name'] ?? '',
      company: json['company'],
      role: json['role'],
      active: json['active'] ?? true,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'fullName': fullName,
      'company': company,
      'role': role,
      'active': active,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
