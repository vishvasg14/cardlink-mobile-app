import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/category_model.dart';
import '../../data/services/api_service.dart';
import '../../core/constants/api_constants.dart';

final categoriesProvider = AsyncNotifierProvider<CategoriesNotifier, List<CategoryModel>>(
  CategoriesNotifier.new,
);

class CategoriesNotifier extends AsyncNotifier<List<CategoryModel>> {
  @override
  Future<List<CategoryModel>> build() async {
    return [];
  }

  Future<void> loadCategories() async {
    state = const AsyncValue.loading();
    try {
      final api = ApiService();
      final response = await api.get(ApiConstants.categories);
      final List data = response.data['categories'] ?? response.data['data'] ?? response.data ?? [];
      state = AsyncValue.data(data.map((e) => CategoryModel.fromJson(e)).toList());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
