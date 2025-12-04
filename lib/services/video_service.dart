// services/video_service.dart
import 'dart:async';
import 'package:church_app/models/video_model.dart';

class VideoService {
  // Mock live stream data with free streaming URLs
  Future<LiveStream?> getLiveStream() async {
    // For testing, use free public streaming URLs
    final liveStreams = [
      LiveStream(
        id: '1',
        title: 'Sunday Morning Service',
        url:
            'https://bitdash-a.akamaihd.net/sample-content/hls/ed/.m3u8', // Free test stream
        pastorName: 'Dr. John Smith',
        pastorImageUrl: 'https://i.pravatar.cc/150?img=1',
        dateTime: 'Live Now - 10:30 AM',
        viewers: 245,
        description: 'Join us for our weekly Sunday worship service.',
      ),
      LiveStream(
        id: '2',
        title: 'Midweek Bible Study',
        url:
            'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8', // Another test stream
        pastorName: 'Pastor Sarah Johnson',
        pastorImageUrl: 'https://i.pravatar.cc/150?img=5',
        dateTime: 'Wednesdays - 7:00 PM',
        viewers: 120,
        description: 'Deep dive into the Book of Romans.',
      ),
    ];

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Return the first stream as "live"
    return liveStreams.first;
  }

  Future<List<Video>> getPastSermons() async {
    // Mock data with free video URLs
    final videos = [
      Video(
        id: '1',
        title: 'The Power of Faith in Difficult Times',
        pastor: 'Dr. John Smith',
        date: DateTime.now().subtract(const Duration(days: 1)),
        videoUrl:
            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
        thumbnailUrl: 'https://i.ytimg.com/vi/YE7VzlLtp-4/maxresdefault.jpg',
        duration: '45:30',
        topic: 'Faith',
        views: 1250,
        isFavorite: true,
      ),
      Video(
        id: '2',
        title: 'Living with Purpose and Passion',
        pastor: 'Pastor Sarah Johnson',
        date: DateTime.now().subtract(const Duration(days: 7)),
        videoUrl:
            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
        thumbnailUrl: 'https://i.ytimg.com/vi/6v2L2UGZJAM/maxresdefault.jpg',
        duration: '38:15',
        topic: 'Purpose',
        views: 890,
      ),
      Video(
        id: '3',
        title: 'Building Strong Relationships',
        pastor: 'Rev. Michael Brown',
        date: DateTime.now().subtract(const Duration(days: 14)),
        videoUrl:
            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
        thumbnailUrl: 'https://i.ytimg.com/vi/0rbCLX8kjYw/maxresdefault.jpg',
        duration: '52:10',
        topic: 'Relationships',
        views: 1560,
        isFavorite: true,
      ),
      Video(
        id: '4',
        title: 'Finding Peace in Chaos',
        pastor: 'Dr. John Smith',
        date: DateTime.now().subtract(const Duration(days: 21)),
        videoUrl:
            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
        thumbnailUrl: 'https://i.ytimg.com/vi/wQO_jTl5eOk/maxresdefault.jpg',
        duration: '41:25',
        topic: 'Peace',
        views: 2100,
      ),
    ];

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    return videos;
  }

  Future<List<Video>> searchVideos(String query) async {
    final allVideos = await getPastSermons();
    return allVideos.where((video) {
      return video.title.toLowerCase().contains(query.toLowerCase()) ||
          video.pastor.toLowerCase().contains(query.toLowerCase()) ||
          video.topic.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
