import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../providers/cards_provider.dart';
import '../../providers/auth_provider.dart';

class MyCardScreen extends ConsumerWidget {
  const MyCardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myCardState = ref.watch(myCardProvider);
    final authState = ref.watch(authStateProvider);
    final user = authState.user;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('My Card')),
      body: myCardState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.badge_outlined, size: 64, color: AppColors.textTertiary),
              const SizedBox(height: AppSpacing.md),
              Text('You haven\'t created your card yet', style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Create My Card'),
              ),
            ],
          ),
        ),
        data: (card) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10)),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      child: Text(
                        (user?.fullName ?? 'U')[0].toUpperCase(),
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(user?.fullName ?? 'Your Name', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    if (card.jobTitle != null) ...[
                      const SizedBox(height: 4),
                      Text(card.jobTitle!, style: TextStyle(color: Colors.white.withValues(alpha: 0.9))),
                    ],
                    if (card.company != null) ...[
                      const SizedBox(height: 4),
                      Text(card.company!, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.w500)),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    if (card.email != null)
                      _MyCardContactRow(Icons.email, card.email!),
                    if (card.phone != null)
                      _MyCardContactRow(Icons.phone, card.phone!),
                    if (card.website != null)
                      _MyCardContactRow(Icons.language, card.website!),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              if (card.shareCode != null) ...[
                Text('Scan to Connect', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
                    ],
                  ),
                  child: QrImageView(
                    data: card.shareCode!,
                    version: QrVersions.auto,
                    size: 200,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Share Code: ${card.shareCode!}',
                  style: TextStyle(color: AppColors.textSecondary, fontFamily: 'monospace'),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Card'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Share.share('Check out my business card! Code: ${card.shareCode ?? card.id}');
                      },
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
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

class _MyCardContactRow extends StatelessWidget {
  final IconData icon;
  final String value;

  const _MyCardContactRow(this.icon, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: Colors.white70),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
