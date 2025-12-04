// widgets/video/video_search_bar.dart
import 'package:flutter/material.dart';

class VideoSearchBar extends StatefulWidget {
  final Function(String) onSearch;

  const VideoSearchBar({super.key, required this.onSearch});

  @override
  State<VideoSearchBar> createState() => _VideoSearchBarState();
}

class _VideoSearchBarState extends State<VideoSearchBar> {
  final TextEditingController _controller = TextEditingController();
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Search sermons by pastor, topic, or date...',
                border: InputBorder.none,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          widget.onSearch('');
                          setState(() {
                            _isSearching = false;
                          });
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {
                  _isSearching = value.isNotEmpty;
                });
                widget.onSearch(value);
              },
            ),
          ),
          if (_isSearching)
            PopupMenuButton<String>(
              onSelected: (value) {
                _controller.text = value;
                widget.onSearch(value);
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'John Smith',
                  child: Text('Pastor: John Smith'),
                ),
                const PopupMenuItem(
                  value: 'Faith',
                  child: Text('Topic: Faith'),
                ),
                const PopupMenuItem(
                  value: '2024-01',
                  child: Text('Date: January 2024'),
                ),
              ],
              icon: const Icon(Icons.filter_list),
            ),
        ],
      ),
    );
  }
}
