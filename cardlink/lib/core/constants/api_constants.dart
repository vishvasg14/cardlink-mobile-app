class ApiConstants {
  static const String baseUrl = 'http://10.102.236.178:5000/api';

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String me = '/auth/me';
  static const String resetPassword = '/auth/reset-password';

  static const String cards = '/cards';
  static const String scanCards = '/cards/scanCards';
  static const String suggestTags = '/cards/suggestTags';
  static const String cardSearch = '/cards/cardSearch';

  static const String categories = '/categories';
  static const String events = '/events';

  static const String myCard = '/my-card';
  static const String profile = '/profile';
  static const String dashboard = '/dashboard';

  static const String adminUsers = '/admin/users';
  static const String adminAuditLogs = '/admin/audit-logs';
  static const String adminErrorLogs = '/admin/error-logs';
  static const String adminStats = '/admin/stats';
}
