class CardModel {
  final String? id;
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
  final List<String>? tags;
  final String? categoryId;
  final String? shareCode;
  final bool? isPublic;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CardModel({
    this.id,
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
    this.tags,
    this.categoryId,
    this.shareCode,
    this.isPublic,
    this.createdAt,
    this.updatedAt,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id']?.toString(),
      ownerId: json['ownerId']?.toString(),
      fullName: json['fullName']?.toString(),
      jobTitle: json['jobTitle']?.toString(),
      company: json['company']?.toString(),
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      website: json['website']?.toString(),
      address: json['address']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
      qrCode: json['qrCode']?.toString(),
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      categoryId: json['categoryId']?.toString(),
      shareCode: json['shareCode']?.toString(),
      isPublic: json['isPublic'],
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'].toString()) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'].toString()) : null,
    );
  }

  factory CardModel.fromJsonSafe(dynamic json) {
    if (json == null) return CardModel();
    if (json is! Map) return CardModel();
    final map = json as Map<String, dynamic>;
    return CardModel(
      id: map['id']?.toString(),
      ownerId: map['ownerId']?.toString(),
      fullName: _toString(map['fullName']),
      jobTitle: _toString(map['jobTitle']),
      company: _toString(map['company']),
      email: _toString(map['email']),
      phone: _toString(map['phone']),
      website: _toString(map['website']),
      address: _toString(map['address']),
      imageUrl: _toString(map['imageUrl']),
      qrCode: _toString(map['qrCode']),
      tags: map['tags'] != null ? List<String>.from(map['tags'].map((e) => e.toString())) : null,
      categoryId: _toString(map['categoryId']),
      shareCode: _toString(map['shareCode']),
      isPublic: map['isPublic'],
      createdAt: map['createdAt'] != null ? DateTime.tryParse(map['createdAt'].toString()) : null,
      updatedAt: map['updatedAt'] != null ? DateTime.tryParse(map['updatedAt'].toString()) : null,
    );
  }

  static String? _toString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (ownerId != null) 'ownerId': ownerId,
      if (fullName != null) 'fullName': fullName,
      if (jobTitle != null) 'jobTitle': jobTitle,
      if (company != null) 'company': company,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (website != null) 'website': website,
      if (address != null) 'address': address,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (qrCode != null) 'qrCode': qrCode,
      if (tags != null) 'tags': tags,
      if (categoryId != null) 'categoryId': categoryId,
      if (shareCode != null) 'shareCode': shareCode,
      if (isPublic != null) 'isPublic': isPublic,
    };
  }
}
