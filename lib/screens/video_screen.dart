// screens/video_screen.dart
import 'package:flutter/material.dart';
import 'package:church_app/widgets/video/live_tv_player.dart';
import 'package:church_app/widgets/video/past_sermons_list.dart';
import 'package:church_app/widgets/video/video_search_bar.dart';
import 'package:church_app/models/video_model.dart';
import 'package:church_app/services/video_service.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final VideoService _videoService = VideoService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sermons & Media'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Live TV'),
            Tab(text: 'Past Sermons'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Live TV Tab
          FutureBuilder<LiveStream?>(
            future: _videoService.getLiveStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildLoadingSkeleton();
              }
              if (snapshot.hasError || snapshot.data == null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.wifi_off,
                        size: 64,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No live stream available',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Check back during service times',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              }
              return LiveTVPlayer(stream: snapshot.data!);
            },
          ),

          // Past Sermons Tab
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: VideoSearchBar(
                  onSearch: (query) {
                    // Implement search functionality
                  },
                ),
              ),
              Expanded(
                child: FutureBuilder<List<Video>>(
                  future: _videoService.getPastSermons(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return ListView.builder(
                        itemCount: 5,
                        itemBuilder: (context, index) =>
                            _buildVideoSkeletonItem(),
                      );
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('Error loading videos: ${snapshot.error}'),
                      );
                    }
                    return PastSermonsList(videos: snapshot.data!);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingSkeleton() {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(16),
          child: SizedBox(
            height: 200,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(width: 150, height: 16, color: Colors.grey[300]),
                  const SizedBox(height: 8),
                  Container(width: 100, height: 12, color: Colors.grey[300]),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildVideoSkeletonItem() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 120,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 16,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 8),
                Container(width: 100, height: 12, color: Colors.grey[300]),
                const SizedBox(height: 8),
                Container(width: 80, height: 12, color: Colors.grey[300]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
