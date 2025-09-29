import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import '../../../../data_modal/event_models.dart';

class EventService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all events
  Future<EventResponse?> getAllEvents() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllEvents);
      if (response != null) {
        return EventResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting all events: $e');
      return null;
    }
  }

  /// Add new event
  Future<Map<String, dynamic>?> addEvent(EventModel event) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.addEvent,
        event.toAddEventJson(),
      );
      return response.body;
    } catch (e) {
      print('Error adding event: $e');
      return null;
    }
  }

  /// Update existing event
  Future<Map<String, dynamic>?> updateEvent(EventModel event) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateEvent,
        event.toUpdateEventJson(),
      );
      return response.body;
    } catch (e) {
      print('Error updating event: $e');
      return null;
    }
  }

  /// Delete event (if needed in future)
  Future<Map<String, dynamic>?> deleteEvent(String eventId) async {
    try {
      var queryParams = {'eventId': eventId};
      final response = await _apiRepository.deleteReq(
        EndPoints.deleteEvent,
        query: queryParams,
      );
      return response.body;
    } catch (e) {
      print('Error deleting event: $e');
      return null;
    }
  }

  /// Get events by status
  Future<EventResponse?> getEventsByStatus(String status) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getAllEvents}?status=$status',
      );
      if (response != null) {
        return EventResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting events by status: $e');
      return null;
    }
  }

  /// Get events by type
  Future<EventResponse?> getEventsByType(String type) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getAllEvents}?type=$type',
      );
      if (response != null) {
        return EventResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting events by type: $e');
      return null;
    }
  }

  /// Get events by date range
  Future<EventResponse?> getEventsByDateRange(
    String startDate,
    String endDate,
  ) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getAllEvents}?startDate=$startDate&endDate=$endDate',
      );
      if (response != null) {
        return EventResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting events by date range: $e');
      return null;
    }
  }
}
