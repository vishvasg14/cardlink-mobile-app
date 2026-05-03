import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/card_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cards_provider.dart';
import '../../providers/events_provider.dart';

// ---------------------------------------------------------------------------
// Providers
// ---------------------------------------------------------------------------

final recentScansCountProvider = Provider<int>((ref) {
  final cards = ref.watch(cardsProvider).value ?? [];
  final sevenDaysAgo = DateTime.now().subtract(const Duration(days: 7));
  return cards
      .where((c) => c.createdAt != null && c.createdAt!.isAfter(sevenDaysAgo))
      .length;
});

final activityFeedProvider = Provider<List<_ActivityItem>>((ref) {
  final cards = ref.watch(cardsProvider).value ?? [];
  final events = ref.watch(eventsProvider).value ?? [];

  final List<_ActivityItem> items = [];

  for (final card in cards.take(10)) {
    if (card.createdAt != null) {
      items.add(_ActivityItem(
        icon: Icons.badge,
        iconColor: AppColors.primary,
        action: 'Card scanned',
        description: card.fullName ?? 'New contact',
        timestamp: card.createdAt!,
        type: _ActivityType.scan,
      ));
    }
  }

  for (final event in events.take(5)) {
    if (event.createdAt != null) {
      items.add(_ActivityItem(
        icon: Icons.event,
        iconColor: AppColors.accent,
        action: 'Event created',
        description: event.name,
        timestamp: event.createdAt,
        type: _ActivityType.event,
      ));
    }
  }

  items.sort((a, b) => b.timestamp.compareTo(a.timestamp));
  return items.take(8).toList();
});

enum _ActivityType { scan, event, updated, deleted }

class _ActivityItem {
  final IconData icon;
  final Color iconColor;
  final String action;
  final String description;
  final DateTime timestamp;
  final _ActivityType type;

  _ActivityItem({
    required this.icon,
    required this.iconColor,
    required this.action,
    required this.description,
    required this.timestamp,
    required this.type,
  });

  String get timeAgo {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${diff.inDays ~/ 7}w ago';
  }
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(cardsProvider.notifier).loadCards();
      ref.read(eventsProvider.notifier).loadEvents();
    });
  }

  Future<void> _refresh() async {
    await Future.wait([
      ref.read(cardsProvider.notifier).loadCards(refresh: true),
      ref.read(eventsProvider.notifier).loadEvents(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final cardsState = ref.watch(cardsProvider);
    final eventsState = ref.watch(eventsProvider);
    final recentScans = ref.watch(recentScansCountProvider);
    final activity = ref.watch(activityFeedProvider);

    final user = authState.user;
    final greeting = _getGreeting();
    final initials = _getInitials(user?.fullName ?? '');

    final isLoading = cardsState.isLoading && cardsState.value == null;
    final isEventsLoading = eventsState.isLoading && eventsState.value == null;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // ── Header ────────────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + AppSpacing.md,
                  left: AppSpacing.lg,
                  right: AppSpacing.lg,
                  bottom: AppSpacing.lg,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.headerGradient,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$greeting, ${user?.fullName?.split(' ').first ?? 'there'}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Here's your contacts overview",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.go('/profile'),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.35),
                              Colors.white.withValues(alpha: 0.15),
                            ],
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            initials,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Scrollable body ───────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.md),

                    // ── Stats Row ────────────────────────────────────────────────
                    _StatsRow(
                      totalCards: isLoading ? null : (cardsState.value?.length ?? 0),
                      recentScans: recentScans,
                      totalEvents: isEventsLoading ? null : (eventsState.value?.length ?? 0),
                      isLoading: isLoading,
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Scan Widget ─────────────────────────────────────────────
                    _ScanWidget(
                      onTap: () => context.go('/scan'),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Quick Actions ───────────────────────────────────────────
                    _QuickActions(onExport: () => _showExportModal(context)),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Recent Cards ────────────────────────────────────────────
                    _SectionHeader(title: 'Recent Cards'),
                    const SizedBox(height: AppSpacing.sm),
                    _RecentCards(
                      cards: isLoading ? null : cardsState.value ?? [],
                      isLoading: isLoading,
                      onViewAll: () => context.go('/cards'),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Overview Grid ───────────────────────────────────────────
                    _SectionHeader(title: 'Overview'),
                    const SizedBox(height: AppSpacing.sm),
                    _OverviewGrid(
                      eventsCount: isEventsLoading ? null : (eventsState.value?.length ?? 0),
                      securityOk: true,
                      lastScanTime: isLoading
                          ? null
                          : (cardsState.value?.isNotEmpty == true
                              ? _lastScanTime(cardsState.value!)
                              : null),
                      onExport: () => _showExportModal(context),
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Activity Feed ──────────────────────────────────────────
                    _SectionHeader(title: 'Activity'),
                    const SizedBox(height: AppSpacing.sm),
                    _ActivityFeed(
                      items: activity,
                      isLoading: isLoading || isEventsLoading,
                    ),

                    const SizedBox(height: AppSpacing.xxl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showExportModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Icon(Icons.file_download_outlined, size: 48, color: AppColors.primary),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Export Cards',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Export all your cards as a CSV or PDF file.',
                style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () { Navigator.pop(ctx); _showSnack(context, 'CSV export coming soon'); },
                      icon: const Icon(Icons.table_chart),
                      label: const Text('CSV'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () { Navigator.pop(ctx); _showSnack(context, 'PDF export coming soon'); },
                      icon: const Icon(Icons.picture_as_pdf),
                      label: const Text('PDF'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  String? _lastScanTime(List<CardModel> cards) {
    final sorted = cards.where((c) => c.createdAt != null).toList()
      ..sort((a, b) => b.createdAt!.compareTo(a.createdAt!));
    if (sorted.isEmpty) return null;
    final diff = DateTime.now().difference(sorted.first.createdAt!);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

// ---------------------------------------------------------------------------
// Section header
// ---------------------------------------------------------------------------

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Stats Row
// ---------------------------------------------------------------------------

class _StatsRow extends StatelessWidget {
  final int? totalCards;
  final int recentScans;
  final int? totalEvents;
  final bool isLoading;

  const _StatsRow({
    this.totalCards,
    required this.recentScans,
    this.totalEvents,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _StatCard(
          icon: Icons.badge, iconColor: AppColors.primary,
          value: totalCards, label: 'Total Cards', isLoading: isLoading,
        )),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: _StatCard(
          icon: Icons.qr_code_scanner, iconColor: AppColors.accent,
          value: recentScans, label: 'Recent Scans', isLoading: false,
        )),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: _StatCard(
          icon: Icons.event, iconColor: const Color(0xFF8B5CF6),
          value: totalEvents, label: 'Events', isLoading: isLoading,
        )),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final int? value;
  final String label;
  final bool isLoading;

  const _StatCard({
    required this.icon, required this.iconColor,
    required this.value, required this.label, required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: AppSpacing.sm),
          isLoading
              ? Container(
                  width: 32, height: 20,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                )
              : Text(
                  '${value ?? 0}',
                  style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Scan Widget
// ---------------------------------------------------------------------------

class _ScanWidget extends StatelessWidget {
  final VoidCallback onTap;
  const _ScanWidget({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md + 4,
        ),
        decoration: BoxDecoration(
          gradient: AppColors.scanWidgetGradient,
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.camera_alt, color: Colors.white, size: 28),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Scan New Card',
                    style: TextStyle(
                      color: Colors.white, fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Use camera or gallery to add',
                    style: TextStyle(
                      color: Colors.white60, fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Quick Actions
// ---------------------------------------------------------------------------

class _QuickActions extends StatelessWidget {
  final VoidCallback onExport;
  const _QuickActions({required this.onExport});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(title: 'Quick Actions'),
        const SizedBox(height: AppSpacing.sm),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _ActionChip(
                icon: Icons.camera_alt,
                label: 'Camera Scan',
                onTap: () => context.go('/scan'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _ActionChip(
                icon: Icons.photo_library,
                label: 'Gallery',
                onTap: () => context.go('/scan?tab=gallery'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _ActionChip(
                icon: Icons.edit,
                label: 'Manual Entry',
                onTap: () => context.go('/scan?tab=manual'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _ActionChip(
                icon: Icons.file_download,
                label: 'Export',
                onTap: onExport,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionChip({
    required this.icon, required this.label, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Recent Cards
// ---------------------------------------------------------------------------

class _RecentCards extends StatelessWidget {
  final List<CardModel>? cards;
  final bool isLoading;
  final VoidCallback onViewAll;

  const _RecentCards({
    this.cards,
    required this.isLoading,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: 110,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
          itemBuilder: (_, __) => _MiniCardSkeleton(),
        ),
      );
    }

    if (cards == null || cards!.isEmpty) {
      return _EmptyCardsState(onTap: () => context.go('/scan'));
    }

    final display = cards!.take(5).toList();
    return Column(
      children: [
        SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: display.length,
            separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              final card = display[index];
              return _MiniCard(
                card: card,
                gradientIndex: index,
                onTap: () {
                  if (card.id != null) {
                    context.push('/cards/${card.id}');
                  }
                },
              );
            },
          ),
        ),
        if (cards!.length > 5) ...[
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onViewAll,
              child: const Text('View all'),
            ),
          ),
        ],
      ],
    );
  }
}

class _MiniCard extends StatelessWidget {
  final CardModel card;
  final int gradientIndex;
  final VoidCallback onTap;

  const _MiniCard({
    required this.card,
    required this.gradientIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          gradient: AppColors.getGradient(gradientIndex),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.fullName ?? 'Unknown',
                  style: const TextStyle(
                    color: Colors.white, fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (card.company != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    card.company!,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
            if (card.tags?.isNotEmpty == true)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  card.tags!.first,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MiniCardSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.border.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
    );
  }
}

class _EmptyCardsState extends StatelessWidget {
  final VoidCallback onTap;
  const _EmptyCardsState({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(Icons.badge_outlined, size: 48, color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No cards yet',
            style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Scan a business card to get started',
            style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton.icon(
            onPressed: onTap,
            icon: const Icon(Icons.qr_code_scanner, size: 18),
            label: const Text('Scan Card'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Overview Grid
// ---------------------------------------------------------------------------

class _OverviewGrid extends StatelessWidget {
  final int? eventsCount;
  final bool securityOk;
  final String? lastScanTime;
  final VoidCallback onExport;

  const _OverviewGrid({
    this.eventsCount,
    required this.securityOk,
    this.lastScanTime,
    required this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.sm,
      crossAxisSpacing: AppSpacing.sm,
      childAspectRatio: 1.6,
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      children: [
        _GridCard(
          icon: Icons.event, iconColor: const Color(0xFF8B5CF6),
          value: '${eventsCount ?? '–'}',
          label: 'Events',
        ),
        _GridCard(
          icon: securityOk ? Icons.lock : Icons.warning,
          iconColor: securityOk ? AppColors.success : AppColors.warning,
          value: securityOk ? 'Secure' : 'Review',
          label: 'Security Status',
        ),
        _GridCard(
          icon: Icons.history,
          iconColor: AppColors.primary,
          value: lastScanTime ?? '–',
          label: 'Last Scan',
        ),
        _GridCard(
          icon: Icons.file_download,
          iconColor: AppColors.accent,
          value: 'Export',
          label: 'Backup Cards',
          onTap: onExport,
        ),
      ],
    );
  }
}

class _GridCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;
  final VoidCallback? onTap;

  const _GridCard({
    required this.icon, required this.iconColor,
    required this.value, required this.label, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8, offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              value,
              style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Activity Feed
// ---------------------------------------------------------------------------

class _ActivityFeed extends StatelessWidget {
  final List<_ActivityItem> items;
  final bool isLoading;

  const _ActivityFeed({required this.items, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Column(
        children: List.generate(
          3,
          (_) => const Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.sm),
            child: _ActivitySkeleton(),
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Icon(Icons.history, size: 40, color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.4)),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'No activity yet',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8, offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              _ActivityRow(item: item),
              if (index < items.length - 1)
                const Divider(height: 1, indent: 56),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final _ActivityItem item;
  const _ActivityRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 2,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: item.iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 18),
          ),
          const SizedBox(width: AppSpacing.sm + 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.action,
                  style: TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  item.description,
                  style: TextStyle(
                    fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text(
            item.timeAgo,
            style: TextStyle(
              fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivitySkeleton extends StatelessWidget {
  const _ActivitySkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: AppSpacing.sm + 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80, height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 120, height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.border.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
