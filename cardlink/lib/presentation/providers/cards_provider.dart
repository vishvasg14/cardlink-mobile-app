import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/card_model.dart';
import '../../data/services/card_service.dart';
import '../providers/auth_provider.dart';

final cardServiceProvider = Provider<CardService>((ref) => CardService(api: ref.read(apiServiceProvider)));

final cardsProvider = AsyncNotifierProvider<CardsNotifier, List<CardModel>>(
  CardsNotifier.new,
);

class CardsNotifier extends AsyncNotifier<List<CardModel>> {
  @override
  Future<List<CardModel>> build() async {
    return [];
  }

  Future<void> loadCards({int page = 1, int size = 20, bool refresh = false}) async {
    debugPrint('[Cards] loadCards: page=$page, refresh=$refresh');
    if (refresh) state = const AsyncValue.loading();
    try {
      final cardService = ref.read(cardServiceProvider);
      final cards = await cardService.getCards(page: page, size: size);
      debugPrint('[Cards] loadCards: got ${cards.length} cards');
      if (page > 1) {
        state = AsyncValue.data([...state.value ?? [], ...cards]);
      } else {
        state = AsyncValue.data(cards);
      }
    } catch (e, st) {
      debugPrint('[Cards] loadCards: error = $e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<CardModel> scanCard(String imageBase64) async {
    debugPrint('[Cards] scanCard called');
    final cardService = ref.read(cardServiceProvider);
    final card = await cardService.scanCard(imageBase64);
    return card;
  }

  Future<void> createCard(Map<String, dynamic> data) async {
    debugPrint('[Cards] createCard: $data');
    try {
      final cardService = ref.read(cardServiceProvider);
      final card = await cardService.createCard(data);
      debugPrint('[Cards] createCard: success');
      state = AsyncValue.data([card, ...state.value ?? []]);
    } catch (e, st) {
      debugPrint('[Cards] createCard: error = $e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateCard(String cardId, Map<String, dynamic> data) async {
    debugPrint('[Cards] updateCard: $cardId');
    try {
      final cardService = ref.read(cardServiceProvider);
      final updated = await cardService.updateCard(cardId, data);
      final cards = state.value ?? [];
      final index = cards.indexWhere((c) => c.id == cardId);
      if (index != -1) {
        cards[index] = updated;
        state = AsyncValue.data([...cards]);
      }
    } catch (e, st) {
      debugPrint('[Cards] updateCard: error = $e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteCard(String cardId) async {
    debugPrint('[Cards] deleteCard: $cardId');
    try {
      final cardService = ref.read(cardServiceProvider);
      await cardService.deleteCard(cardId);
      state = AsyncValue.data(
        (state.value ?? []).where((c) => c.id != cardId).toList(),
      );
    } catch (e, st) {
      debugPrint('[Cards] deleteCard: error = $e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> togglePublic(String cardId) async {
    debugPrint('[Cards] togglePublic: $cardId');
    try {
      final cardService = ref.read(cardServiceProvider);
      final updated = await cardService.togglePublic(cardId);
      final cards = state.value ?? [];
      final index = cards.indexWhere((c) => c.id == cardId);
      if (index != -1) {
        cards[index] = updated;
        state = AsyncValue.data([...cards]);
      }
    } catch (e, st) {
      debugPrint('[Cards] togglePublic: error = $e');
      state = AsyncValue.error(e, st);
    }
  }
}

final cardDetailProvider = FutureProvider.family<CardModel, String>((ref, cardId) async {
  debugPrint('[Cards] cardDetailProvider: $cardId');
  final cardService = ref.read(cardServiceProvider);
  return cardService.getCard(cardId);
});

final myCardProvider = FutureProvider<CardModel>((ref) async {
  debugPrint('[Cards] myCardProvider');
  final cardService = ref.read(cardServiceProvider);
  return cardService.getMyCard();
});

final searchCardsProvider = FutureProvider.family<List<CardModel>, String>((ref, query) async {
  debugPrint('[Cards] searchCardsProvider: $query');
  final cardService = ref.read(cardServiceProvider);
  return cardService.searchCards(query);
});

final publicCardProvider = FutureProvider.family<CardModel, String>((ref, shareCode) async {
  debugPrint('[Cards] publicCardProvider: $shareCode');
  final cardService = ref.read(cardServiceProvider);
  return cardService.getPublicCard(shareCode);
});
