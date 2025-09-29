class StreamModel {
  final int streamId;
  final String streamName;
  final bool isActive;

  StreamModel({
    required this.streamId,
    required this.streamName,
    required this.isActive,
  });

  factory StreamModel.fromJson(Map<String, dynamic> json) {
    return StreamModel(
      streamId: json['streamId'] ?? 0,
      streamName: json['streamName'] ?? '',
      isActive: json['isActive'] ?? true, // Default to true since API doesn't return this field
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'streamId': streamId,
      'streamName': streamName,
      'isActive': isActive,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StreamModel &&
        other.streamId == streamId &&
        other.streamName == streamName &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return streamId.hashCode ^
        streamName.hashCode ^
        isActive.hashCode;
  }
}


