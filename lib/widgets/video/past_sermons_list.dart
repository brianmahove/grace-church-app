// widgets/video/past_sermons_list.dart
import 'package:flutter/material.dart';
import 'package:church_app/models/video_model.dart';
import 'package:church_app/widgets/video/video_player_dialog.dart';
import 'package:church_app/services/history_service.dart';
import 'package:intl/intl.dart';

class PastSermonsList extends StatefulWidget {
  final List<Video> videos;

  const PastSermonsList({super.key, required this.videos});

  @override
  State<PastSermonsList> createState() => _PastSermonsListState();
}

class _PastSermonsListState extends State<PastSermonsList> {
  final HistoryService _historyService = HistoryService();
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    List<Video> filteredVideos = _filterVideos();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              FilterChip(
                selected: _filter == 'all',
                label: const Text('All'),
                onSelected: (selected) {
                  setState(() {
                    _filter = 'all';
                  });
                },
              ),
              const SizedBox(width: 8),
              FilterChip(
                selected: _filter == 'recent',
                label: const Text('Recent'),
                onSelected: (selected) {
                  setState(() {
                    _filter = 'recent';
                  });
                },
              ),
              const SizedBox(width: 8),
              FilterChip(
                selected: _filter == 'favorites',
                label: const Text('Favorites'),
                onSelected: (selected) {
                  setState(() {
                    _filter = 'favorites';
                  });
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredVideos.length,
            itemBuilder: (context, index) {
              final video = filteredVideos[index];
              return _buildVideoItem(video);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVideoItem(Video video) {
    final progress = _historyService.getVideoProgress(video.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () async {
          await showDialog(
            context: context,
            builder: (context) => VideoPlayerDialog(video: video),
          );
          setState(() {}); // Refresh progress indicator
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: 120,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(video.thumbnailUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (progress > 0)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.black54,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        video.duration,
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video.pastor,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMM dd, yyyy').format(video.date),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            video.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: video.isFavorite
                                ? Theme.of(context).colorScheme.error
                                : null,
                          ),
                          onPressed: () {
                            // Toggle favorite
                          },
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.download_outlined),
                          onPressed: () {
                            // Download video
                          },
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        const Spacer(),
                        Chip(
                          label: Text(video.topic),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Video> _filterVideos() {
    switch (_filter) {
      case 'recent':
        return widget.videos
            .where(
              (video) => video.date.isAfter(
                DateTime.now().subtract(const Duration(days: 30)),
              ),
            )
            .toList();
      case 'favorites':
        return widget.videos.where((video) => video.isFavorite).toList();
      default:
        return widget.videos;
    }
  }
}
