class CardModel {
  final String id;
  final String? ownerId;
  final String? fullName;
  final String? jobTitle;
  final String? company;
  final String? email;
  final String? phone;
  final String? website;
  final String? address;
  final String? imageUrl;
  final String? qrCode;
  final List<String> tags;
  final String? categoryId;
  final String? shareCode;
  final bool isPublic;
  final DateTime createdAt;
  final DateTime updatedAt;

  CardModel({
    required this.id,
    this.ownerId,
    this.fullName,
    this.jobTitle,
    this.company,
    this.email,
    this.phone,
    this.website,
    this.address,
    this.imageUrl,
    this.qrCode,
    this.tags = const [],
    this.categoryId,
    this.shareCode,
    this.isPublic = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'] ?? json['_id'] ?? '',
      ownerId: json['ownerId'] ?? json['owner_id'],
      fullName: json['fullName'] ?? json['full_name'],
      jobTitle: json['jobTitle'] ?? json['job_title'],
      company: json['company'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
      address: json['address'],
      imageUrl: json['imageUrl'] ?? json['image_url'],
      qrCode: json['qrCode'] ?? json['qr_code'],
      tags: List<String>.from(json['tags'] ?? []),
      categoryId: json['categoryId'] ?? json['category_id'],
      shareCode: json['shareCode'] ?? json['share_code'],
      isPublic: json['isPublic'] ?? json['is_public'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ownerId': ownerId,
      'fullName': fullName,
      'jobTitle': jobTitle,
      'company': company,
      'email': email,
      'phone': phone,
      'website': website,
      'address': address,
      'imageUrl': imageUrl,
      'qrCode': qrCode,
      'tags': tags,
      'categoryId': categoryId,
      'shareCode': shareCode,
      'isPublic': isPublic,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  CardModel copyWith({
    String? id,
    String? ownerId,
    String? fullName,
    String? jobTitle,
    String? company,
    String? email,
    String? phone,
    String? website,
    String? address,
    String? imageUrl,
    String? qrCode,
    List<String>? tags,
    String? categoryId,
    String? shareCode,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CardModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      fullName: fullName ?? this.fullName,
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      address: address ?? this.address,
      imageUrl: imageUrl ?? this.imageUrl,
      qrCode: qrCode ?? this.qrCode,
      tags: tags ?? this.tags,
      categoryId: categoryId ?? this.categoryId,
      shareCode: shareCode ?? this.shareCode,
      isPublic: isPublic ?? this.isPublic,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
