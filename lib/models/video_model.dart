// models/video_model.dart
class LiveStream {
  final String id;
  final String title;
  final String url;
  final String pastorName;
  final String pastorImageUrl;
  final String dateTime;
  final int viewers;
  final String? description;

  LiveStream({
    required this.id,
    required this.title,
    required this.url,
    required this.pastorName,
    required this.pastorImageUrl,
    required this.dateTime,
    required this.viewers,
    this.description,
  });
}

class Video {
  final String id;
  final String title;
  final String pastor;
  final DateTime date;
  final String videoUrl;
  final String thumbnailUrl;
  final String duration;
  final String topic;
  final bool isFavorite;
  final int views;

  Video({
    required this.id,
    required this.title,
    required this.pastor,
    required this.date,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.topic,
    this.isFavorite = false,
    this.views = 0,
  });
}

class VideoProgress {
  final String videoId;
  final double progress;
  final DateTime lastWatched;

  VideoProgress({
    required this.videoId,
    required this.progress,
    required this.lastWatched,
  });
}
