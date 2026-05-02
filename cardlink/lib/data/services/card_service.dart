import '../models/card_model.dart';
import 'api_service.dart';
import '../../core/constants/api_constants.dart';

class CardService {
  final ApiService _api;

  CardService({ApiService? api}) : _api = api ?? ApiService();

  Future<List<CardModel>> getCards({int page = 1, int size = 20}) async {
    final response = await _api.get(
      ApiConstants.cards,
      queryParameters: {'page': page, 'size': size},
    );
    final List data = response.data['cards'] ?? response.data['data'] ?? response.data ?? [];
    return data.map((e) => CardModel.fromJson(e)).toList();
  }

  Future<CardModel> getCard(String cardId) async {
    final response = await _api.get('${ApiConstants.cards}/$cardId');
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> scanCard(String imageBase64) async {
    final response = await _api.post(
      ApiConstants.scanCards,
      data: {'imageBase64': imageBase64},
    );
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> createCard(Map<String, dynamic> data) async {
    final response = await _api.post(ApiConstants.cards, data: data);
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> updateCard(String cardId, Map<String, dynamic> data) async {
    final response = await _api.patch('${ApiConstants.cards}/$cardId', data: data);
    return CardModel.fromJson(response.data);
  }

  Future<void> deleteCard(String cardId) async {
    await _api.delete('${ApiConstants.cards}/$cardId');
  }

  Future<CardModel> togglePublic(String cardId) async {
    final response = await _api.patch('${ApiConstants.cards}/$cardId/public');
    return CardModel.fromJson(response.data);
  }

  Future<List<String>> suggestTags(String query) async {
    final response = await _api.get(
      ApiConstants.suggestTags,
      queryParameters: {'q': query},
    );
    return List<String>.from(response.data['tags'] ?? response.data ?? []);
  }

  Future<List<CardModel>> searchCards(String query) async {
    final response = await _api.get(
      ApiConstants.cardSearch,
      queryParameters: {'q': query},
    );
    final List data = response.data['cards'] ?? response.data['data'] ?? response.data ?? [];
    return data.map((e) => CardModel.fromJson(e)).toList();
  }

  Future<CardModel> getMyCard() async {
    final response = await _api.get(ApiConstants.myCard);
    return CardModel.fromJson(response.data);
  }

  Future<CardModel> getPublicCard(String shareCode) async {
    final response = await _api.get('${ApiConstants.cards}/public/$shareCode');
    return CardModel.fromJson(response.data);
  }
}
