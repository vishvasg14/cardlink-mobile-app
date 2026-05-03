import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/constants/api_constants.dart';
import '../../../data/models/admin_stats.dart';

final adminStatsProvider = FutureProvider<AdminStats>((ref) async {
  final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
  final response = await dio.get(ApiConstants.adminStats);
  return AdminStats.fromJson(response.data);
});

final adminUsersProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
  final response = await dio.get(ApiConstants.adminUsers, queryParameters: {'page': 1, 'size': 50});
  return response.data;
});

final adminAuditLogsProvider = FutureProvider<List<AuditLogModel>>((ref) async {
  final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
  final response = await dio.get(ApiConstants.adminAuditLogs, queryParameters: {'page': 1, 'size': 50});
  final List data = response.data['logs'] ?? response.data['data'] ?? [];
  return data.map((e) => AuditLogModel.fromJson(e)).toList();
});

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});
  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Stats'),
            Tab(text: 'Users'),
            Tab(text: 'Audit Logs'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _StatsTab(),
          _UsersTab(),
          _AuditLogsTab(),
        ],
      ),
    );
  }
}

class _StatsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsState = ref.watch(adminStatsProvider);

    return statsState.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (stats) => Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _StatCard(title: 'Total Users', value: stats.totalUsers.toString(), color: AppColors.primary)),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: _StatCard(title: 'Total Cards', value: stats.totalCards.toString(), color: AppColors.secondary)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(child: _StatCard(title: 'Active', value: stats.activeUsers.toString(), color: AppColors.success)),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: _StatCard(title: 'Inactive', value: stats.inactiveUsers.toString(), color: AppColors.textTertiary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _UsersTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersState = ref.watch(adminUsersProvider);

    return usersState.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (data) {
        final users = data['users'] ?? data['data'] ?? [];
        return ListView.builder(
          padding: const EdgeInsets.all(AppSpacing.md),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return Card(
              color: Theme.of(context).colorScheme.surface,
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                  child: Text(
                    (user['fullName'] ?? 'U')[0].toUpperCase(),
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(user['fullName'] ?? 'Unknown'),
                subtitle: Text(user['email'] ?? ''),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: (user['active'] ?? false)
                        ? AppColors.success.withValues(alpha: 0.15)
                        : AppColors.error.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    (user['active'] ?? false) ? 'Active' : 'Inactive',
                    style: TextStyle(
                      fontSize: 12,
                      color: (user['active'] ?? false) ? AppColors.success : AppColors.error,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _AuditLogsTab extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsState = ref.watch(adminAuditLogsProvider);

    return logsState.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (logs) => logs.isEmpty
          ? Center(child: Text('No audit logs', style: TextStyle(color: AppColors.textSecondary)))
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: logs.length,
              itemBuilder: (context, index) {
                final log = logs[index];
                return Card(
                  color: Theme.of(context).colorScheme.surface,
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: ListTile(
                    leading: Icon(
                      log.isErrorLog ? Icons.error_outline : Icons.info_outline,
                      color: log.isErrorLog ? AppColors.error : AppColors.primary,
                    ),
                    title: Text(log.action, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(log.userEmail, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    trailing: Text(
                      log.httpMethod,
                      style: TextStyle(
                        color: log.httpMethod == 'POST'
                            ? AppColors.success
                            : log.httpMethod == 'DELETE'
                                ? AppColors.error
                                : AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
