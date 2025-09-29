class EventModel {
  final int? eventId;
  final String? title;
  final String? type;
  final String? date;
  final String? time;
  final String? description;
  final String? status;

  EventModel({
    this.eventId,
    this.title,
    this.type,
    this.date,
    this.time,
    this.description,
    this.status,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      eventId: json['eventId'],
      title: json['title'],
      type: json['type'],
      date: json['date'],
      time: json['time'],
      description: json['description'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'eventId': eventId ?? 0,
      'title': title ?? '',
      'type': type ?? '',
      'date': date ?? '',
      'time': time ?? '',
      'description': description ?? '',
      'status': status ?? '',
    };
  }

  Map<String, dynamic> toAddEventJson() {
    return {
      'eventId': 0, // Always 0 for new events
      'title': title ?? '',
      'type': type ?? '',
      'date': date ?? '',
      'time': time ?? '',
      'description': description ?? '',
      'status': status ?? 'upcoming',
    };
  }

  Map<String, dynamic> toUpdateEventJson() {
    return {
      'eventId': eventId ?? 0,
      'title': title ?? '',
      'type': type ?? '',
      'date': date ?? '',
      'time': time ?? '',
      'description': description ?? '',
      'status': status ?? 'upcoming',
    };
  }

  EventModel copyWith({
    int? eventId,
    String? title,
    String? type,
    String? date,
    String? time,
    String? description,
    String? status,
  }) {
    return EventModel(
      eventId: eventId ?? this.eventId,
      title: title ?? this.title,
      type: type ?? this.type,
      date: date ?? this.date,
      time: time ?? this.time,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }
}

class EventResponse {
  final List<EventModel> data;
  final String? message;
  final int? status;

  EventResponse({required this.data, this.message, this.status});

  factory EventResponse.fromJson(Map<String, dynamic> json) {
    return EventResponse(
      data:
          (json['data'] as List<dynamic>?)
              ?.map((item) => EventModel.fromJson(item))
              .toList() ??
          [],
      message: json['message'],
      status: json['status'],
    );
  }
}

class EventType {
  static const String cultural = 'cultural';
  static const String competition = 'competition';
  static const String event = 'event';
  static const String meeting = 'meeting';
  static const String other = 'other';

  static const List<String> allTypes = [
    cultural,
    competition,
    event,
    meeting,
    other,
  ];

  static String getDisplayName(String type) {
    switch (type) {
      case cultural:
        return 'Cultural';
      case competition:
        return 'Competition';
      case event:
        return 'Event';
      case meeting:
        return 'Meeting';
      case other:
        return 'Other';
      default:
        return type;
    }
  }

  static String getCapitalizedType(String type) {
    switch (type) {
      case cultural:
        return 'Cultural';
      case competition:
        return 'Competition';
      case event:
        return 'Event';
      case meeting:
        return 'Meeting';
      case other:
        return 'Other';
      default:
        return type;
    }
  }
}

class EventStatus {
  static const String pending = 'pending';
  static const String approved = 'approved';
  static const String upcoming = 'upcoming';
  static const String completed = 'completed';
  static const String cancelled = 'cancelled';

  static const List<String> allStatuses = [
    pending,
    approved,
    upcoming,
    completed,
    cancelled,
  ];

  static String getDisplayName(String status) {
    switch (status) {
      case pending:
        return 'Pending';
      case approved:
        return 'Approved';
      case upcoming:
        return 'Upcoming';
      case completed:
        return 'Completed';
      case cancelled:
        return 'Cancelled';
      default:
        return status;
    }
  }

  static String getCapitalizedStatus(String status) {
    switch (status) {
      case pending:
        return 'Pending';
      case approved:
        return 'Approved';
      case upcoming:
        return 'Upcoming';
      case completed:
        return 'Completed';
      case cancelled:
        return 'Cancelled';
      default:
        return status;
    }
  }
}
