import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/event_model.dart';
import '../../data/services/event_service.dart';
import 'auth_provider.dart';

final eventServiceProvider = Provider<EventService>((ref) {
  return EventService(api: ref.read(apiServiceProvider));
});

final eventsProvider = AsyncNotifierProvider<EventsNotifier, List<EventModel>>(
  EventsNotifier.new,
);

class EventsNotifier extends AsyncNotifier<List<EventModel>> {
  EventService get _service => ref.read(eventServiceProvider);

  @override
  Future<List<EventModel>> build() async {
    return [];
  }

  Future<void> loadEvents() async {
    debugPrint('[Events] loadEvents');
    state = const AsyncValue.loading();
    try {
      final events = await _service.getEvents();
      debugPrint('[Events] loadEvents: got ${events.length} events');
      state = AsyncValue.data(events);
    } catch (e, st) {
      debugPrint('[Events] loadEvents: error = $e');
      state = const AsyncValue.data([]);
    }
  }

  Future<void> createEvent(Map<String, dynamic> data) async {
    debugPrint('[Events] createEvent: $data');
    try {
      final event = await _service.createEvent(data);
      state = AsyncValue.data([event, ...state.value ?? []]);
    } catch (e, st) {
      debugPrint('[Events] createEvent: error = $e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateEvent(String id, Map<String, dynamic> data) async {
    debugPrint('[Events] updateEvent: $id');
    try {
      final updated = await _service.updateEvent(id, data);
      final events = state.value ?? [];
      final index = events.indexWhere((e) => e.id == id);
      if (index != -1) {
        events[index] = updated;
        state = AsyncValue.data([...events]);
      }
    } catch (e, st) {
      debugPrint('[Events] updateEvent: error = $e');
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteEvent(String id) async {
    debugPrint('[Events] deleteEvent: $id');
    try {
      await _service.deleteEvent(id);
      state = AsyncValue.data(
        (state.value ?? []).where((e) => e.id != id).toList(),
      );
    } catch (e, st) {
      debugPrint('[Events] deleteEvent: error = $e');
      state = AsyncValue.error(e, st);
    }
  }
}
