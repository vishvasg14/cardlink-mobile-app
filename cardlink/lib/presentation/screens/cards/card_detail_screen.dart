import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/card_model.dart';
import '../../providers/cards_provider.dart';

class CardDetailScreen extends ConsumerWidget {
  final String cardId;

  const CardDetailScreen({super.key, required this.cardId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardState = ref.watch(cardDetailProvider(cardId));

    ref.listen<AsyncValue<CardModel>>(
      cardDetailProvider(cardId),
      (prev, next) {
        if (next.hasError && prev?.hasError != true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${next.error}'), backgroundColor: AppColors.error),
          );
        }
      },
    );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Card Details'),
        actions: [
          cardState.whenOrNull(
            data: (card) => IconButton(
              icon: const Icon(Icons.share),
              onPressed: () => Share.share('Check out this card: ${card.shareCode ?? card.id ?? ''}'),
            ),
          ) ?? const SizedBox.shrink(),
        ],
      ),
      body: cardState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: AppSpacing.md),
              Text('Failed to load card', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              ElevatedButton.icon(
                onPressed: () => ref.invalidate(cardDetailProvider(cardId)),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (card) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                      child: Text(
                        (card.fullName ?? '?')[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(card.fullName ?? 'Unknown', style: Theme.of(context).textTheme.headlineSmall),
                    if (card.jobTitle != null) ...[
                      const SizedBox(height: 4),
                      Text(card.jobTitle!, style: TextStyle(color: AppColors.textSecondary)),
                    ],
                    if (card.company != null) ...[
                      const SizedBox(height: 4),
                      Text(card.company!, style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Contact Info', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.md),
              _ContactTile(icon: Icons.email, label: 'Email', value: card.email),
              _ContactTile(icon: Icons.phone, label: 'Phone', value: card.phone),
              _ContactTile(icon: Icons.language, label: 'Website', value: card.website),
              _ContactTile(icon: Icons.location_on, label: 'Address', value: card.address),
              if ((card.tags?.isNotEmpty ?? false)) ...[
                const SizedBox(height: AppSpacing.lg),
                Text('Tags', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: (card.tags ?? []).map<Widget>((tag) => Chip(
                    label: Text(tag, style: const TextStyle(fontSize: 12)),
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  )).toList(),
                ),
              ],
              if (card.shareCode != null) ...[
                const SizedBox(height: AppSpacing.lg),
                Text('Share Card', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: QrImageView(
                    data: card.shareCode!,
                    version: QrVersions.auto,
                    size: 200,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: Text(card.shareCode!, style: TextStyle(color: AppColors.textSecondary, fontFamily: 'monospace')),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        if (card.id != null) {
                          ref.read(cardsProvider.notifier).togglePublic(card.id!);
                          ref.invalidate(cardDetailProvider(cardId));
                        }
                      },
                      icon: Icon((card.isPublic ?? false) == true ? Icons.lock : Icons.public),
                      label: Text((card.isPublic ?? false) == true ? 'Make Private' : 'Make Public'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit'),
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
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;

  const _ContactTile({required this.icon, required this.label, this.value});

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                Text(value!, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
