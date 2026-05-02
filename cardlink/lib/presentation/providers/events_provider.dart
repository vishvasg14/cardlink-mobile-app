import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/event_model.dart';
import '../../data/services/api_service.dart';
import '../../core/constants/api_constants.dart';

final eventsProvider = AsyncNotifierProvider<EventsNotifier, List<EventModel>>(
  EventsNotifier.new,
);

class EventsNotifier extends AsyncNotifier<List<EventModel>> {
  @override
  Future<List<EventModel>> build() async {
    return [];
  }

  Future<void> loadEvents() async {
    debugPrint('[Events] loadEvents');
    state = const AsyncValue.loading();
    try {
      final api = ApiService();
      final response = await api.get(ApiConstants.events);
      final List data = response.data['events'] ?? response.data['data'] ?? response.data ?? [];
      debugPrint('[Events] loadEvents: got ${data.length} events');
      state = AsyncValue.data(data.map((e) => EventModel.fromJson(e)).toList());
    } catch (e, st) {
      debugPrint('[Events] loadEvents: error = $e');
      state = AsyncValue.error(e, st);
    }
  }
}
