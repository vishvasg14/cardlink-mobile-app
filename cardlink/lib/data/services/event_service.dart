import '../../core/constants/api_constants.dart';
import '../models/event_model.dart';
import 'api_service.dart';

class EventService {
  final ApiService api;

  EventService({required this.api});

  Future<List<EventModel>> getEvents() async {
    final response = await api.get(ApiConstants.events);
    final List data = response.data['events'] ?? response.data['data'] ?? response.data ?? [];
    return data.map((e) => EventModel.fromJson(e)).toList();
  }

  Future<EventModel> createEvent(Map<String, dynamic> data) async {
    final response = await api.post(ApiConstants.events, data: data);
    return EventModel.fromJson(response.data['event'] ?? response.data);
  }

  Future<EventModel> updateEvent(String id, Map<String, dynamic> data) async {
    final response = await api.patch('${ApiConstants.events}/$id', data: data);
    return EventModel.fromJson(response.data['event'] ?? response.data);
  }

  Future<void> deleteEvent(String id) async {
    await api.delete('${ApiConstants.events}/$id');
  }
}
