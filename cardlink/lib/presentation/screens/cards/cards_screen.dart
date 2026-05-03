import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/card_model.dart';
import '../../providers/cards_provider.dart';
import '../../providers/categories_provider.dart';

// ---------------------------------------------------------------------------
// Providers
// ---------------------------------------------------------------------------

final _selectedChipsProvider = StateProvider<Set<String>>((ref) => {'All'});

final _searchQueryProvider = StateProvider<String>((ref) => '');

final _filteredCardsProvider = Provider<List<CardModel>>((ref) {
  final cards = ref.watch(cardsProvider).valueOrNull ?? [];
  final query = ref.watch(_searchQueryProvider).toLowerCase();
  final selectedChips = ref.watch(_selectedChipsProvider);

  return cards.where((card) {
    // Filter by category chip
    if (!selectedChips.contains('All')) {
      final chipMatch = selectedChips.any((chip) {
        return card.categoryId?.toLowerCase() == chip.toLowerCase() ||
            _categoryNameFromId(card.categoryId).toLowerCase() == chip.toLowerCase();
      });
      if (!chipMatch) return false;
    }

    // Filter by search query
    if (query.isNotEmpty) {
      final name = card.fullName?.toLowerCase() ?? '';
      final company = card.company?.toLowerCase() ?? '';
      final jobTitle = card.jobTitle?.toLowerCase() ?? '';
      final email = card.email?.toLowerCase() ?? '';
      if (!name.contains(query) &&
          !company.contains(query) &&
          !jobTitle.contains(query) &&
          !email.contains(query)) {
        return false;
      }
    }

    return true;
  }).toList();
});

String _categoryNameFromId(String? id) {
  if (id == null) return '';
  final catMap = {
    '1': 'Client',
    '2': 'Colleague',
    '3': 'Partner',
    '4': 'Vendor',
  };
  return catMap[id] ?? id;
}

// ---------------------------------------------------------------------------
// Main Screen
// ---------------------------------------------------------------------------

class CardsScreen extends ConsumerStatefulWidget {
  const CardsScreen({super.key});

  @override
  ConsumerState<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends ConsumerState<CardsScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(cardsProvider.notifier).loadCards(page: 1, size: 50);
      ref.read(categoriesProvider.notifier).loadCategories();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref.read(_searchQueryProvider.notifier).state = value;
  }

  void _clearSearch() {
    _searchController.clear();
    ref.read(_searchQueryProvider.notifier).state = '';
  }

  void _toggleChip(String chip) {
    final notifier = ref.read(_selectedChipsProvider.notifier);
    final current = ref.read(_selectedChipsProvider);

    if (chip == 'All') {
      notifier.state = {'All'};
      return;
    }

    final next = Set<String>.from(current);
    next.remove('All');

    if (next.contains(chip)) {
      next.remove(chip);
      if (next.isEmpty) next.add('All');
    } else {
      next.add(chip);
    }

    notifier.state = next;
  }

  Future<void> _onRefresh() async {
    await ref.read(cardsProvider.notifier).loadCards(page: 1, size: 50, refresh: true);
  }

  void _showActionsSheet(CardModel card) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _CardActionsSheet(
        card: card,
        onEdit: () {
          Navigator.pop(context);
          context.go('/cards/${card.id}');
        },
        onDelete: () => _confirmDelete(card),
        onShare: () {
          Navigator.pop(context);
          _shareCard(card);
        },
        onLinkEvent: () {
          Navigator.pop(context);
          _linkToEvent(card);
        },
        onExport: () {
          Navigator.pop(context);
          _exportCard(card);
        },
      ),
    );
  }

  Future<void> _confirmDelete(CardModel card) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Card'),
        content: Text('Are you sure you want to delete "${card.fullName ?? 'this card'}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(cardsProvider.notifier).deleteCard(card.id ?? '');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Card deleted')),
        );
      }
    }
  }

  void _shareCard(CardModel card) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Share Card'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.link),
              title: const Text('Copy Link'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link copied to clipboard')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.qr_code),
              title: const Text('Show QR Code'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('QR code feature coming soon')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _linkToEvent(CardModel card) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Link to Event'),
        content: const Text('Event picker coming soon.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _exportCard(CardModel card) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Export feature coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardsState = ref.watch(cardsProvider);
    final filteredCards = ref.watch(_filteredCardsProvider);
    final selectedChips = ref.watch(_selectedChipsProvider);

    ref.listen(cardsProvider, (prev, next) {
      if (next.hasError && prev?.hasError != true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${next.error}'),
            backgroundColor: AppColors.error,
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: _onRefresh,
            ),
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'My Cards',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            _CardCountBadge(count: filteredCards.length),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view_rounded, color: AppColors.textSecondary),
            onPressed: () => context.go('/categories'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: _SearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
                onClear: _clearSearch,
              ),
            ),

            // Filter chips
            _FilterChipsRow(
              selectedChips: selectedChips,
              onToggle: _toggleChip,
            ),

            const SizedBox(height: AppSpacing.xs),

            // Card list
            Expanded(
              child: cardsState.when(
                loading: () => _buildLoadingSkeletons(),
                error: (_, __) => _buildErrorState(),
                data: (_) {
                  if (filteredCards.isEmpty) {
                    return _EmptyState(
                      hasFilters: ref.watch(_searchQueryProvider).isNotEmpty ||
                          !selectedChips.contains('All'),
                      onAddCard: () => context.go('/scan'),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: _onRefresh,
                    color: AppColors.primary,
                    child: ListView.builder(
                      padding: const EdgeInsets.only(
                        left: AppSpacing.md,
                        right: AppSpacing.md,
                        bottom: 80,
                      ),
                      itemCount: filteredCards.length,
                      itemBuilder: (context, index) {
                        final card = filteredCards[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: _CardItem(
                            card: card,
                            gradientIndex: index,
                            onTap: () => context.go('/cards/${card.id ?? ''}'),
                            onLongPress: () => _showActionsSheet(card),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/scan'),
        backgroundColor: AppColors.primary,
        elevation: 4,
        child: const Icon(Icons.qr_code_scanner, color: Colors.white),
      ),
    );
  }

  Widget _buildLoadingSkeletons() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: 6,
      itemBuilder: (context, index) => const Padding(
        padding: EdgeInsets.only(bottom: AppSpacing.sm),
        child: _CardSkeleton(),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 56, color: AppColors.error),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Failed to load cards',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Check your connection and try again',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 13),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: _onRefresh,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
                const SizedBox(width: AppSpacing.md),
                ElevatedButton.icon(
                  onPressed: () => context.go('/scan'),
                  icon: const Icon(Icons.qr_code_scanner),
                  label: const Text('Scan Card'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Card count badge
// ---------------------------------------------------------------------------

class _CardCountBadge extends StatelessWidget {
  final int count;
  const _CardCountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Search bar
// ---------------------------------------------------------------------------

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        hintText: 'Search by name, company, title...',
        hintStyle: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 14),
        prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary, size: 20),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, size: 18, color: AppColors.textSecondary),
                onPressed: onClear,
              )
            : null,
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Filter chips
// ---------------------------------------------------------------------------

class _FilterChipsRow extends StatelessWidget {
  final Set<String> selectedChips;
  final ValueChanged<String> onToggle;

  const _FilterChipsRow({
    required this.selectedChips,
    required this.onToggle,
  });

  static const _chips = ['All', 'Client', 'Colleague', 'Partner', 'Vendor'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: _chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final chip = _chips[index];
          final selected = selectedChips.contains(chip);
          return _FilterChip(label: chip, selected: selected, onTap: () => onToggle(chip));
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: selected ? null : Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Card item
// ---------------------------------------------------------------------------

class _CardItem extends StatelessWidget {
  final CardModel card;
  final int gradientIndex;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const _CardItem({
    required this.card,
    required this.gradientIndex,
    required this.onTap,
    required this.onLongPress,
  });

  Color _categoryColor() {
    final id = card.categoryId?.toLowerCase();
    final name = card.fullName?.toLowerCase() ?? '';
    final colorMap = {
      'client': const Color(0xFF2261F2),
      'colleague': const Color(0xFF00C896),
      'partner': const Color(0xFF8B5CF6),
      'vendor': const Color(0xFFF59E0B),
    };
    for (final entry in colorMap.entries) {
      if (id == entry.key || name.contains(entry.key)) return entry.value;
    }
    return const Color(0xFF8C8C99);
  }

  String _categoryLabel() {
    final id = card.categoryId;
    final name = card.fullName?.toLowerCase() ?? '';
    final labelMap = {
      '1': 'Client',
      '2': 'Colleague',
      '3': 'Partner',
      '4': 'Vendor',
    };
    if (id != null && labelMap.containsKey(id)) return labelMap[id]!;
    for (final entry in labelMap.entries) {
      if (name.contains(entry.key.toLowerCase())) return entry.value;
    }
    return id ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final gradient = AppColors.getGradient(gradientIndex);
    final categoryColor = _categoryColor();
    final categoryLabel = _categoryLabel();

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(12, 7, 12, 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: name + category badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    card.fullName ?? 'Unknown',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (categoryLabel.isNotEmpty) ...[
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      categoryLabel,
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        color: categoryColor,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 2),
            // Company
            Text(
              card.company ?? '',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.8),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 1),
            // Job title
            Text(
              card.jobTitle ?? '',
              style: TextStyle(
                fontSize: 10,
                color: Colors.white.withValues(alpha: 0.7),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            // Bottom row: timestamp
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatTimestamp(card.createdAt),
                  style: TextStyle(
                    fontSize: 8,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 12,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Card skeleton
// ---------------------------------------------------------------------------

class _CardSkeleton extends StatefulWidget {
  const _CardSkeleton();

  @override
  State<_CardSkeleton> createState() => _CardSkeletonState();
}

class _CardSkeletonState extends State<_CardSkeleton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0.35, end: 0.75).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          height: 76,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _shimmerBox(120, 16, _animation.value),
                  _shimmerBox(60, 22, _animation.value, radius: 12),
                ],
              ),
              const Spacer(),
              _shimmerBox(100, 14, _animation.value),
              const SizedBox(height: 6),
              _shimmerBox(140, 13, _animation.value),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _shimmerBox(60, 11, _animation.value),
                  _shimmerBox(16, 16, _animation.value),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _shimmerBox(double width, double height, double opacity, {double radius = 4}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Color.lerp(AppColors.border, AppColors.textSecondary, opacity),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  final bool hasFilters;
  final VoidCallback onAddCard;

  const _EmptyState({required this.hasFilters, required this.onAddCard});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.badge_outlined,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              hasFilters ? 'No Matching Cards' : 'No Cards Yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              hasFilters
                  ? 'Try adjusting your search or filters'
                  : 'Scan your first card or add one manually',
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            if (!hasFilters)
              ElevatedButton.icon(
                onPressed: onAddCard,
                icon: const Icon(Icons.qr_code_scanner),
                label: const Text('Add First Card'),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Card actions bottom sheet
// ---------------------------------------------------------------------------

class _CardActionsSheet extends StatelessWidget {
  final CardModel card;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onShare;
  final VoidCallback onLinkEvent;
  final VoidCallback onExport;

  const _CardActionsSheet({
    required this.card,
    required this.onEdit,
    required this.onDelete,
    required this.onShare,
    required this.onLinkEvent,
    required this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.primaryLight,
                  child: Text(
                    (card.fullName ?? '?')[0].toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.fullName ?? 'Unknown',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      if (card.company != null)
                        Text(
                          card.company!,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1),
          _ActionTile(
            icon: Icons.edit_outlined,
            label: 'Edit Details',
            onTap: onEdit,
          ),
          _ActionTile(
            icon: Icons.link,
            label: 'Link to Event',
            onTap: onLinkEvent,
          ),
          _ActionTile(
            icon: Icons.share_outlined,
            label: 'Share Card',
            onTap: onShare,
          ),
          _ActionTile(
            icon: Icons.download_outlined,
            label: 'Export',
            onTap: onExport,
          ),
          const Divider(height: 1),
          _ActionTile(
            icon: Icons.delete_outline,
            label: 'Delete',
            color: AppColors.error,
            onTap: onDelete,
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color ?? Theme.of(context).colorScheme.onSurfaceVariant, size: 22),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          color: color ?? Theme.of(context).colorScheme.onSurface,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
    );
  }
}

// ---------------------------------------------------------------------------
// Timestamp formatting
// ---------------------------------------------------------------------------

String _formatTimestamp(DateTime? dateTime) {
  if (dateTime == null) return '';

  final now = DateTime.now();
  final diff = now.difference(dateTime);

  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays == 1) return 'Yesterday';
  if (diff.inDays < 7) return '${diff.inDays}d ago';

  final months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final month = months[dateTime.month - 1];
  final day = dateTime.day;
  final year = dateTime.year == now.year ? '' : ', ${dateTime.year}';
  return '$month $day$year';
}
