import '../models/card_model.dart';
import 'api_service.dart';
import '../../core/constants/api_constants.dart';

class CardService {
  final ApiService _api;

  CardService({required ApiService api}) : _api = api;

  Future<List<CardModel>> getCards({int page = 1, int size = 20}) async {
    final response = await _api.get(
      ApiConstants.cards,
      queryParameters: {'page': page, 'size': size},
    );
    final List data = response.data is List ? response.data : response.data['cards'] ?? response.data['data'] ?? response.data ?? [];
    return data.map((e) => CardModel.fromJson(e)).toList();
  }

  Future<CardModel> getCard(String cardId) async {
    final response = await _api.get('${ApiConstants.cards}/$cardId');
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> scanCard(String imageBase64) async {
    final response = await _api.post(
      '/cards/scanCards',
      data: {'imageBase64': imageBase64},
    );
    return CardModel.fromJson(response.data is List ? response.data[0] : response.data);
  }

  Future<CardModel> createCard(Map<String, dynamic> data) async {
    final response = await _api.post(ApiConstants.cards, data: data);
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> updateCard(String cardId, Map<String, dynamic> data) async {
    final response = await _api.put('${ApiConstants.cards}/$cardId', data: data);
    return CardModel.fromJson(response.data);
  }

  Future<void> deleteCard(String cardId) async {
    await _api.delete('${ApiConstants.cards}/$cardId');
  }

  Future<CardModel> togglePublic(String cardId) async {
    final response = await _api.post('${ApiConstants.cards}/$cardId/toggle-public', data: {});
    return CardModel.fromJson(response.data);
  }

  Future<List<String>> suggestTags(String query) async {
    final response = await _api.get(
      '/public/scan/suggest-tags',
      queryParameters: {'q': query},
    );
    return List<String>.from(response.data is List ? response.data : response.data['tags'] ?? response.data ?? []);
  }

  Future<List<CardModel>> searchCards(String query) async {
    final response = await _api.get(
      '/cards/search',
      queryParameters: {'q': query},
    );
    final List data = response.data is List ? response.data : response.data['cards'] ?? response.data['data'] ?? response.data ?? [];
    return data.map((e) => CardModel.fromJson(e)).toList();
  }

  Future<CardModel> getMyCard() async {
    final response = await _api.get('/cards/my-card');
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> getPublicCard(String shareCode) async {
    final response = await _api.get('/public/cards/$shareCode');
    return CardModel.fromJson(response.data);
  }
}
