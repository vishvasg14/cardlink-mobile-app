class AdminStats {
  final int totalUsers;
  final int activeUsers;
  final int inactiveUsers;
  final int totalCards;

  AdminStats({
    required this.totalUsers,
    required this.activeUsers,
    required this.inactiveUsers,
    required this.totalCards,
  });

  factory AdminStats.fromJson(Map<String, dynamic> json) {
    return AdminStats(
      totalUsers: json['totalUsers'] ?? json['total_users'] ?? 0,
      activeUsers: json['activeUsers'] ?? json['active_users'] ?? 0,
      inactiveUsers: json['inactiveUsers'] ?? json['inactive_users'] ?? 0,
      totalCards: json['totalCards'] ?? json['total_cards'] ?? 0,
    );
  }
}

class AuditLogModel {
  final String id;
  final String errorUuid;
  final String action;
  final String entityType;
  final String entityId;
  final String? details;
  final String userEmail;
  final String? ipAddress;
  final String httpMethod;
  final String requestUri;
  final String? exceptionType;
  final String? stackTrace;
  final DateTime createdAt;

  AuditLogModel({
    required this.id,
    required this.errorUuid,
    required this.action,
    required this.entityType,
    required this.entityId,
    this.details,
    required this.userEmail,
    this.ipAddress,
    required this.httpMethod,
    required this.requestUri,
    this.exceptionType,
    this.stackTrace,
    required this.createdAt,
  });

  factory AuditLogModel.fromJson(Map<String, dynamic> json) {
    return AuditLogModel(
      id: json['id'] ?? json['_id'] ?? '',
      errorUuid: json['errorUuid'] ?? json['error_uuid'] ?? '',
      action: json['action'] ?? '',
      entityType: json['entityType'] ?? json['entity_type'] ?? '',
      entityId: json['entityId'] ?? json['entity_id'] ?? '',
      details: json['details'],
      userEmail: json['userEmail'] ?? json['user_email'] ?? '',
      ipAddress: json['ipAddress'] ?? json['ip_address'],
      httpMethod: json['httpMethod'] ?? json['http_method'] ?? '',
      requestUri: json['requestUri'] ?? json['request_uri'] ?? '',
      exceptionType: json['exceptionType'] ?? json['exception_type'],
      stackTrace: json['stackTrace'] ?? json['stack_trace'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  bool get isErrorLog => action.toUpperCase() == 'ERROR' ||
      exceptionType != null;
}
