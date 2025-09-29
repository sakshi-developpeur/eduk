import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../data_modal/event_models.dart';
import '../services/event_service.dart';

class EventController extends BaseController {
  final EventService _eventService = Get.find<EventService>();

  // Observable variables
  final RxList<EventModel> events = <EventModel>[].obs;
  final RxList<EventModel> filteredEvents = <EventModel>[].obs;
  final RxBool isAddingEvent = false.obs;
  final RxBool isUpdatingEvent = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedTypeFilter = 'all'.obs;
  final RxString selectedStatusFilter = 'all'.obs;

  // Form controllers
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final RxString selectedType = ''.obs;
  final RxString selectedStatus = 'upcoming'.obs;
  final RxString selectedDate = ''.obs;
  final RxString selectedTime = ''.obs;
  final RxInt editingEventId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadEvents();
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  /// Load all events
  Future<void> loadEvents() async {
    try {
      setLoadingState(true);
      final response = await _eventService.getAllEvents();
      if (response != null && response.data.isNotEmpty) {
        events.assignAll(response.data);
        _applyFilters();
      } else {
        events.clear();
        filteredEvents.clear();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load events: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Apply filters to events
  void _applyFilters() {
    List<EventModel> filtered = events.where((event) {
      // Search filter
      bool matchesSearch =
          searchQuery.value.isEmpty ||
          (event.title?.toLowerCase().contains(
                searchQuery.value.toLowerCase(),
              ) ??
              false) ||
          (event.description?.toLowerCase().contains(
                searchQuery.value.toLowerCase(),
              ) ??
              false);

      // Type filter
      bool matchesType =
          selectedTypeFilter.value == 'all' ||
          event.type == selectedTypeFilter.value;

      // Status filter
      bool matchesStatus =
          selectedStatusFilter.value == 'all' ||
          event.status == selectedStatusFilter.value;

      return matchesSearch && matchesType && matchesStatus;
    }).toList();

    // Sort by date (newest first)
    filtered.sort((a, b) {
      if (a.date == null || b.date == null) return 0;
      return b.date!.compareTo(a.date!);
    });

    filteredEvents.assignAll(filtered);
  }

  /// Update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Update type filter
  void updateTypeFilter(String type) {
    selectedTypeFilter.value = type;
    _applyFilters();
  }

  /// Update status filter
  void updateStatusFilter(String status) {
    selectedStatusFilter.value = status;
    _applyFilters();
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedTypeFilter.value = 'all';
    selectedStatusFilter.value = 'all';
    _applyFilters();
  }

  /// Initialize form for adding new event
  void initializeAddEvent() {
    titleController.clear();
    descriptionController.clear();
    selectedTime.value = '';
    selectedType.value = '';
    selectedStatus.value = 'upcoming';
    selectedDate.value = '';
    selectedTime.value = '';
    editingEventId.value = 0;
  }

  /// Initialize form for editing event
  void initializeEditEvent(EventModel event) {
    titleController.text = event.title ?? '';
    descriptionController.text = event.description ?? '';
    selectedTime.value = event.time ?? '';
    selectedType.value = event.type ?? '';
    selectedStatus.value = event.status ?? 'upcoming';
    selectedDate.value = event.date ?? '';
    selectedTime.value = event.time ?? '';
    editingEventId.value = event.eventId ?? 0;
  }

  /// Add new event
  Future<void> addEvent() async {
    if (!_validateForm()) return;

    try {
      isAddingEvent.value = true;

      final event = EventModel(
        eventId: 0,
        title: titleController.text.trim(),
        type: selectedType.value,
        date: selectedDate.value,
        time: selectedTime.value,
        description: descriptionController.text.trim(),
        status: selectedStatus.value,
      );

      final response = await _eventService.addEvent(event);
      if (response != null) {
        showSuccessMessage(message: 'Event added successfully');
        await loadEvents();
        Get.back();
      } else {
        showErrorMessage(message: 'Failed to add event');
      }
    } catch (e) {
      showErrorMessage(message: 'Error adding event: $e');
    } finally {
      isAddingEvent.value = false;
    }
  }

  /// Update existing event
  Future<void> updateEvent() async {
    if (!_validateForm()) return;

    try {
      isUpdatingEvent.value = true;

      final event = EventModel(
        eventId: editingEventId.value,
        title: titleController.text.trim(),
        type: selectedType.value,
        date: selectedDate.value,
        time: selectedTime.value,
        description: descriptionController.text.trim(),
        status: selectedStatus.value,
      );

      final response = await _eventService.updateEvent(event);
      if (response != null) {
        showSuccessMessage(message: 'Event updated successfully');
        await loadEvents();
        Get.back();
      } else {
        showErrorMessage(message: 'Failed to update event');
      }
    } catch (e) {
      showErrorMessage(message: 'Error updating event: $e');
    } finally {
      isUpdatingEvent.value = false;
    }
  }

  /// Delete event
  Future<void> deleteEvent(EventModel event) async {
    try {
      final response = await _eventService.deleteEvent(
        event.eventId.toString(),
      );
      if (response != null) {
        showSuccessMessage(message: 'Event deleted successfully');
        await loadEvents();
      } else {
        showErrorMessage(message: 'Failed to delete event');
      }
    } catch (e) {
      showErrorMessage(message: 'Error deleting event: $e');
    }
  }

  /// Validate form
  bool _validateForm() {
    if (titleController.text.trim().isEmpty) {
      showErrorMessage(message: 'Please enter event title');
      return false;
    }
    if (selectedType.value.isEmpty) {
      showErrorMessage(message: 'Please select event type');
      return false;
    }
    if (selectedDate.value.isEmpty) {
      showErrorMessage(message: 'Please select event date');
      return false;
    }
    if (selectedTime.value.isEmpty) {
      showErrorMessage(message: 'Please enter event time');
      return false;
    }
    if (descriptionController.text.trim().isEmpty) {
      showErrorMessage(message: 'Please enter event description');
      return false;
    }
    return true;
  }

  /// Select date
  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value.isNotEmpty
          ? DateTime.tryParse(selectedDate.value) ?? DateTime.now()
          : DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      selectedDate.value = picked.toIso8601String().split('T')[0];
    }
  }

  /// Select time
  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime.value.isNotEmpty
          ? TimeOfDay(
              hour: int.tryParse(selectedTime.value.split(':')[0]) ?? 9,
              minute: int.tryParse(selectedTime.value.split(':')[1]) ?? 0,
            )
          : const TimeOfDay(hour: 9, minute: 0),
    );

    if (picked != null) {
      selectedTime.value =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    }
    update();
  }

  /// Get event statistics
  Map<String, int> get eventStats {
    final stats = <String, int>{
      'total': events.length,
      'pending': 0,
      'approved': 0,
      'upcoming': 0,
      'completed': 0,
      'cancelled': 0,
    };

    for (final event in events) {
      if (event.status != null && stats.containsKey(event.status)) {
        stats[event.status!] = (stats[event.status!] ?? 0) + 1;
      }
    }

    return stats;
  }

  /// Get type statistics
  Map<String, int> get typeStats {
    final stats = <String, int>{
      'cultural': 0,
      'competition': 0,
      'event': 0,
      'meeting': 0,
      'other': 0,
    };

    for (final event in events) {
      if (event.type != null && stats.containsKey(event.type)) {
        stats[event.type!] = (stats[event.type!] ?? 0) + 1;
      }
    }

    return stats;
  }

  /// Check if event is today
  bool isEventToday(EventModel event) {
    if (event.date == null) return false;
    final eventDate = DateTime.tryParse(event.date!);
    if (eventDate == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final eventDateOnly = DateTime(
      eventDate.year,
      eventDate.month,
      eventDate.day,
    );

    return eventDateOnly.isAtSameMomentAs(today);
  }

  /// Check if event is upcoming (future date)
  bool isEventUpcoming(EventModel event) {
    if (event.date == null) return false;
    final eventDate = DateTime.tryParse(event.date!);
    if (eventDate == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final eventDateOnly = DateTime(
      eventDate.year,
      eventDate.month,
      eventDate.day,
    );

    return eventDateOnly.isAfter(today);
  }

  /// Check if event is past
  bool isEventPast(EventModel event) {
    if (event.date == null) return false;
    final eventDate = DateTime.tryParse(event.date!);
    if (eventDate == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final eventDateOnly = DateTime(
      eventDate.year,
      eventDate.month,
      eventDate.day,
    );

    return eventDateOnly.isBefore(today);
  }

  /// Get formatted date
  String getFormattedDate(String? date) {
    if (date == null || date.isEmpty) return 'No date';

    try {
      final parsedDate = DateTime.parse(date);
      return '${parsedDate.day}/${parsedDate.month}/${parsedDate.year}';
    } catch (e) {
      return date;
    }
  }

  /// Get formatted time
  String getFormattedTime(String? time) {
    if (time == null || time.isEmpty) return 'No time';

    try {
      // Handle different time formats
      if (time.contains(' ')) {
        // Format like "10 Am" or "16:29"
        return time;
      } else if (time.contains(':')) {
        // Format like "16:29"
        final parts = time.split(':');
        if (parts.length == 2) {
          final hour = int.tryParse(parts[0]) ?? 0;
          final minute = int.tryParse(parts[1]) ?? 0;

          if (hour == 0) {
            return '12:${minute.toString().padLeft(2, '0')} AM';
          } else if (hour < 12) {
            return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} AM';
          } else if (hour == 12) {
            return '12:${minute.toString().padLeft(2, '0')} PM';
          } else {
            return '${(hour - 12).toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} PM';
          }
        }
      }

      return time;
    } catch (e) {
      return time;
    }
  }
}
