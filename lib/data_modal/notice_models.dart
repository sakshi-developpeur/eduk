class NoticeModel {
  int? noticeId;
  String? title;
  String? content;
  String? status;

  NoticeModel({this.noticeId, this.title, this.content, this.status});

  NoticeModel.fromJson(Map<String, dynamic> json) {
    noticeId = json['noticeId'];
    title = json['title'];
    content = json['content'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['noticeId'] = noticeId;
    data['title'] = title;
    data['content'] = content;
    data['status'] = status;
    return data;
  }

  // For adding new notice
  Map<String, dynamic> toAddJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['content'] = content;
    data['status'] = status;
    return data;
  }

  // For updating notice
  Map<String, dynamic> toUpdateJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['noticeId'] = noticeId;
    data['title'] = title;
    data['content'] = content;
    data['status'] = status;
    return data;
  }

  // Computed properties
  String get displayTitle => title ?? 'Untitled Notice';
  String get displayContent => content ?? 'No content';
  String get displayStatus => status ?? 'Pending';

  bool get isApproved => status?.toLowerCase() == 'approved';
  bool get isRejected => status?.toLowerCase() == 'rejected';
  bool get isPending => status == null || status?.toLowerCase() == 'pending';

  String get statusDisplay {
    switch (status?.toLowerCase()) {
      case 'approved':
        return 'Approved';
      case 'rejected':
        return 'Rejected';
      case 'pending':
      case null:
        return 'Pending';
      default:
        return 'Unknown';
    }
  }
}

class NoticeFormData {
  String title;
  String content;
  String status;
  int noticeId;

  NoticeFormData({
    this.title = '',
    this.content = '',
    this.status = '',
    this.noticeId = 0,
  });

  Map<String, dynamic> toJson() {
    return {'title': title, 'content': content, 'status': status};
  }

  Map<String, dynamic> toUpdateJson(int noticeId) {
    return {
      'noticeId': noticeId,
      'title': title,
      'content': content,
      'status': status,
    };
  }

  bool get isValid {
    return title.trim().isNotEmpty && content.trim().isNotEmpty;
  }

  void clear() {
    title = '';
    content = '';
    status = '';
    noticeId = 0;
  }

  void setDataFromNotice(NoticeModel notice) {
    title = notice.title ?? '';
    content = notice.content ?? '';
    status = notice.status ?? 'pending';
    noticeId = notice.noticeId ?? 0;
  }
}

class NoticeResponse {
  final List<NoticeModel> notices;
  final String message;
  final int status;

  NoticeResponse({
    required this.notices,
    required this.message,
    required this.status,
  });

  factory NoticeResponse.fromJson(Map<String, dynamic> json) {
    return NoticeResponse(
      notices:
          (json['data'] as List<dynamic>?)
              ?.map((item) => NoticeModel.fromJson(item))
              .toList() ??
          [],
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

// Notice status options
class NoticeStatus {
  static const String pending = 'pending';
  static const String approved = 'approved';
  static const String rejected = 'rejected';

  static const List<String> allStatuses = [pending, approved, rejected];

  static String getDisplayName(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'Approved';
      case 'rejected':
        return 'Rejected';
      case 'pending':
        return 'Pending';
      default:
        return 'Unknown';
    }
  }
}
