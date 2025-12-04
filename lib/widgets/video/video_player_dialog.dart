// widgets/video/video_player_dialog.dart
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:church_app/models/video_model.dart';
import 'package:church_app/services/history_service.dart';

class VideoPlayerDialog extends StatefulWidget {
  final Video video;

  const VideoPlayerDialog({super.key, required this.video});

  @override
  State<VideoPlayerDialog> createState() => _VideoPlayerDialogState();
}

class _VideoPlayerDialogState extends State<VideoPlayerDialog> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  final HistoryService _historyService = HistoryService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(widget.video.videoUrl),
      );

      await _videoPlayerController.initialize();

      // Get saved progress
      final savedProgress = _historyService.getVideoProgress(widget.video.id);
      if (savedProgress > 0) {
        final position = _videoPlayerController.value.duration * savedProgress;
        _videoPlayerController.seekTo(position);
      }

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Theme.of(context).colorScheme.primary,
          handleColor: Theme.of(context).colorScheme.primary,
          backgroundColor: Colors.grey.shade700,
          bufferedColor: Colors.grey.shade500,
        ),
        additionalOptions: (context) => [
          OptionItem(
            onTap: (ctx) {
              // your download logic
            },
            iconData: Icons.download,
            title: 'Download',
          ),
          OptionItem(
            onTap: (ctx) {
              // your share logic
            },
            iconData: Icons.share,
            title: 'Share',
          ),
        ],
      );

      // Listen for position changes to save progress
      _videoPlayerController.addListener(_saveProgress);

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      // Handle error
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _saveProgress() {
    if (_videoPlayerController.value.isPlaying) {
      final position = _videoPlayerController.value.position;
      final duration = _videoPlayerController.value.duration;
      if (duration.inSeconds > 0) {
        final progress = position.inSeconds / duration.inSeconds;
        _historyService.saveVideoProgress(widget.video.id, progress);
      }
    }
  }

  @override
  void dispose() {
    _videoPlayerController.removeListener(_saveProgress);
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(0),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(0),
        ),
        child: Stack(
          children: [
            if (_isLoading)
              Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.primary,
                ),
              )
            else if (_chewieController != null)
              Chewie(controller: _chewieController!),
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              left: 16,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.video.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.video.pastor} • ${widget.video.date}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          widget.video.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          // Toggle favorite
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.download, color: Colors.white),
                        onPressed: () {
                          // Download
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.white),
                        onPressed: () {
                          // Share
                        },
                      ),
                      const Spacer(),
                      Chip(
                        label: Text(
                          widget.video.topic,
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(0.5),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
