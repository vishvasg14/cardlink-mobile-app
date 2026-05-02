import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/card_model.dart';
import '../../data/services/card_service.dart';

final cardServiceProvider = Provider<CardService>((ref) => CardService());

final cardsProvider = AsyncNotifierProvider<CardsNotifier, List<CardModel>>(
  CardsNotifier.new,
);

class CardsNotifier extends AsyncNotifier<List<CardModel>> {
  @override
  Future<List<CardModel>> build() async {
    return [];
  }

  Future<void> loadCards({int page = 1, int size = 20, bool refresh = false}) async {
    if (refresh) state = const AsyncValue.loading();
    try {
      final cardService = ref.read(cardServiceProvider);
      final cards = await cardService.getCards(page: page, size: size);
      if (page > 1) {
        state = AsyncValue.data([...state.value ?? [], ...cards]);
      } else {
        state = AsyncValue.data(cards);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<CardModel> scanCard(String imageBase64) async {
    final cardService = ref.read(cardServiceProvider);
    final card = await cardService.scanCard(imageBase64);
    return card;
  }

  Future<void> createCard(Map<String, dynamic> data) async {
    final cardService = ref.read(cardServiceProvider);
    final card = await cardService.createCard(data);
    state = AsyncValue.data([card, ...state.value ?? []]);
  }

  Future<void> updateCard(String cardId, Map<String, dynamic> data) async {
    final cardService = ref.read(cardServiceProvider);
    final updated = await cardService.updateCard(cardId, data);
    final cards = state.value ?? [];
    final index = cards.indexWhere((c) => c.id == cardId);
    if (index != -1) {
      cards[index] = updated;
      state = AsyncValue.data([...cards]);
    }
  }

  Future<void> deleteCard(String cardId) async {
    final cardService = ref.read(cardServiceProvider);
    await cardService.deleteCard(cardId);
    state = AsyncValue.data(
      (state.value ?? []).where((c) => c.id != cardId).toList(),
    );
  }

  Future<void> togglePublic(String cardId) async {
    final cardService = ref.read(cardServiceProvider);
    final updated = await cardService.togglePublic(cardId);
    final cards = state.value ?? [];
    final index = cards.indexWhere((c) => c.id == cardId);
    if (index != -1) {
      cards[index] = updated;
      state = AsyncValue.data([...cards]);
    }
  }
}

final cardDetailProvider = FutureProvider.family<CardModel, String>((ref, cardId) async {
  final cardService = ref.read(cardServiceProvider);
  return cardService.getCard(cardId);
});

final myCardProvider = FutureProvider<CardModel>((ref) async {
  final cardService = ref.read(cardServiceProvider);
  return cardService.getMyCard();
});

final searchCardsProvider = FutureProvider.family<List<CardModel>, String>((ref, query) async {
  final cardService = ref.read(cardServiceProvider);
  return cardService.searchCards(query);
});

final publicCardProvider = FutureProvider.family<CardModel, String>((ref, shareCode) async {
  final cardService = ref.read(cardServiceProvider);
  return cardService.getPublicCard(shareCode);
});
