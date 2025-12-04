import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ForumScreen extends StatefulWidget {
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'Popular', 'Recent', 'Prayer'];

  final List<ForumPost> _posts = [
    ForumPost(
      id: '1',
      title: 'Prayer for Healing',
      content:
          'My mother is in the hospital and needs prayer for healing. She has been diagnosed with pneumonia.',
      author: 'Sarah Johnson',
      authorAvatar: 'https://i.pravatar.cc/150?img=5',
      category: 'Prayer Request',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 24,
      comments: 8,
      isPinned: true,
    ),
    ForumPost(
      id: '2',
      title: 'Bible Study Discussion - John 3:16',
      content:
          'Let\'s discuss the meaning and implications of John 3:16. What does "everlasting life" mean to you?',
      author: 'Pastor Michael',
      authorAvatar: 'https://i.pravatar.cc/150?img=1',
      category: 'Bible Study',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      likes: 42,
      comments: 15,
      isPinned: false,
    ),
    ForumPost(
      id: '3',
      title: 'Thanksgiving for Job Opportunity',
      content:
          'I wanted to share my gratitude for the new job opportunity I received this week. Thank you all for your prayers!',
      author: 'David Wilson',
      authorAvatar: 'https://i.pravatar.cc/150?img=3',
      category: 'Testimony',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      likes: 31,
      comments: 12,
      isPinned: false,
    ),
    ForumPost(
      id: '4',
      title: 'Community Outreach Volunteers Needed',
      content:
          'We need volunteers for our community outreach program next Saturday. Please sign up if you can help!',
      author: 'Church Admin',
      authorAvatar: 'https://i.pravatar.cc/150?img=8',
      category: 'Announcement',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      likes: 18,
      comments: 5,
      isPinned: true,
    ),
    ForumPost(
      id: '5',
      title: 'Question about Baptism',
      content:
          'I have questions about the baptism process. Can someone share their experience and what to expect?',
      author: 'New Member',
      authorAvatar: 'https://i.pravatar.cc/150?img=10',
      category: 'Questions',
      timestamp: DateTime.now().subtract(const Duration(days: 4)),
      likes: 12,
      comments: 7,
      isPinned: false,
    ),
  ];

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
        title: const Text('Community Forum'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Discussion'),
            Tab(text: 'Prayer Wall'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Discussion Tab
          _buildDiscussionTab(),
          // Prayer Wall Tab
          _buildPrayerWallTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showCreatePostDialog(context);
        },
        icon: const Icon(Icons.add),
        label: const Text('New Post'),
      ),
    );
  }

  Widget _buildDiscussionTab() {
    return Column(
      children: [
        // Filter Chips
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _filters.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: FilterChip(
                  label: Text(_filters[index]),
                  selected: _selectedFilter == index,
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = index;
                    });
                  },
                ),
              );
            },
          ),
        ),
        const Divider(height: 1),

        // Posts List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _posts.length,
            itemBuilder: (context, index) {
              final post = _posts[index];
              return _buildPostCard(context, post);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPrayerWallTab() {
    final prayerRequests = _posts
        .where((post) => post.category == 'Prayer Request')
        .toList();

    return Column(
      children: [
        // Prayer Wall Header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            children: [
              Icon(
                Icons.favorite,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                'Prayer Wall',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Share your prayer requests and pray for others',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  _showCreatePrayerRequestDialog(context);
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Prayer Request'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),

        // Prayer Requests List
        Expanded(
          child: prayerRequests.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.person_add_disabled,
                        size: 64,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No prayer requests yet',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Be the first to share a prayer request',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: prayerRequests.length,
                  itemBuilder: (context, index) {
                    final prayer = prayerRequests[index];
                    return _buildPrayerCard(context, prayer);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildPostCard(BuildContext context, ForumPost post) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          _showPostDetails(context, post);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(post.authorAvatar),
                    radius: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.author,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          _formatTimestamp(post.timestamp),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                  if (post.isPinned)
                    Icon(
                      Icons.push_pin,
                      size: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Category
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getCategoryColor(context, post.category),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  post.category,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Title
              Text(post.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),

              // Content Preview
              Text(
                post.content,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),

              // Actions
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // Like post
                    },
                    icon: Icon(
                      Icons.favorite_border,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    tooltip: 'Like',
                  ),
                  Text(
                    '${post.likes}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    onPressed: () {
                      _showPostDetails(context, post);
                    },
                    icon: Icon(
                      Icons.comment_outlined,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    tooltip: 'Comment',
                  ),
                  Text(
                    '${post.comments}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      // Share post
                    },
                    icon: Icon(
                      Icons.share_outlined,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    tooltip: 'Share',
                  ),
                  IconButton(
                    onPressed: () {
                      // Save post
                    },
                    icon: Icon(
                      Icons.bookmark_border,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    tooltip: 'Save',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerCard(BuildContext context, ForumPost prayer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Prayer Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.favorite,
                    color: Theme.of(context).colorScheme.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Prayer Request',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Posted by ${prayer.author} • ${_formatTimestamp(prayer.timestamp)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Prayer Content
            Text(prayer.content, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),

            // Prayer Actions
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Pray for this request
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Praying for ${prayer.author}\'s request',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.handshake),
                  label: const Text('Pray'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    _showPostDetails(context, prayer);
                  },
                  icon: const Icon(Icons.comment),
                  label: const Text('Encourage'),
                ),
                const Spacer(),
                Text(
                  '${prayer.likes} praying',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showPostDetails(BuildContext context, ForumPost post) {
    final comments = [
      Comment(
        id: '1',
        content: 'Praying for you and your mother!',
        author: 'John Doe',
        authorAvatar: 'https://i.pravatar.cc/150?img=2',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        likes: 5,
      ),
      Comment(
        id: '2',
        content: 'May God bring complete healing and restoration.',
        author: 'Mary Smith',
        authorAvatar: 'https://i.pravatar.cc/150?img=4',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        likes: 3,
      ),
      Comment(
        id: '3',
        content: 'Our prayer group will include her in our prayers tonight.',
        author: 'Prayer Team',
        authorAvatar: 'https://i.pravatar.cc/150?img=6',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        likes: 7,
      ),
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.9,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  // Draggable Handle
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: Container(
                        width: 60,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.outline,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),

                  // Post Content
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Post Header
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    post.authorAvatar,
                                  ),
                                  radius: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        post.author,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleLarge,
                                      ),
                                      Text(
                                        _formatTimestamp(post.timestamp),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    // Share post
                                  },
                                  icon: const Icon(Icons.share_outlined),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Category
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _getCategoryColor(
                                  context,
                                  post.category,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                post.category,
                                style: Theme.of(context).textTheme.labelMedium
                                    ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Title
                            Text(
                              post.title,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 16),

                            // Content
                            Text(
                              post.content,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 24),

                            // Stats
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    // Like post
                                  },
                                  icon: Icon(
                                    Icons.favorite_border,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                                ),
                                Text('${post.likes}'),
                                const SizedBox(width: 16),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.comment_outlined,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                                ),
                                Text('${post.comments}'),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {
                                    // Bookmark post
                                  },
                                  icon: const Icon(Icons.bookmark_border),
                                ),
                              ],
                            ),
                            const Divider(height: 32),

                            // Comments Header
                            Text(
                              'Comments (${comments.length})',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 16),

                            // Comments List
                            ...comments.map((comment) {
                              return _buildCommentCard(context, comment);
                            }),

                            const SizedBox(height: 32),

                            // Add Comment
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Add a comment',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 12),
                                    TextFormField(
                                      maxLines: 3,
                                      decoration: const InputDecoration(
                                        hintText: 'Write your comment here...',
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          // Submit comment
                                          Navigator.pop(context);
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text('Comment posted!'),
                                            ),
                                          );
                                        },
                                        child: const Text('Post Comment'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCommentCard(BuildContext context, Comment comment) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(comment.authorAvatar),
                  radius: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment.author,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        _formatTimestamp(comment.timestamp),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // Like comment
                  },
                  icon: Icon(
                    Icons.favorite_border,
                    size: 16,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                Text(
                  '${comment.likes}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              comment.content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  void _showCreatePostDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Create New Post'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: 'Discussion',
                  items: const [
                    DropdownMenuItem(
                      value: 'Discussion',
                      child: Text('Discussion'),
                    ),
                    DropdownMenuItem(
                      value: 'Prayer Request',
                      child: Text('Prayer Request'),
                    ),
                    DropdownMenuItem(
                      value: 'Testimony',
                      child: Text('Testimony'),
                    ),
                    DropdownMenuItem(
                      value: 'Question',
                      child: Text('Question'),
                    ),
                    DropdownMenuItem(
                      value: 'Announcement',
                      child: Text('Announcement'),
                    ),
                  ],
                  onChanged: (value) {},
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Content',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Create post
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Post created successfully!')),
                );
              },
              child: const Text('Post'),
            ),
          ],
        );
      },
    );
  }

  void _showCreatePrayerRequestDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Prayer Request'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Prayer Request',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                    hintText: 'Share your prayer request...',
                  ),
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Share anonymously'),
                  value: false,
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Submit prayer request
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Prayer request added to the wall'),
                  ),
                );
              },
              child: const Text('Add to Prayer Wall'),
            ),
          ],
        );
      },
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return DateFormat('MMM d, yyyy').format(timestamp);
    }
  }

  Color _getCategoryColor(BuildContext context, String category) {
    switch (category) {
      case 'Prayer Request':
        return Colors.red;
      case 'Bible Study':
        return Colors.blue;
      case 'Testimony':
        return Colors.green;
      case 'Announcement':
        return Colors.orange;
      case 'Questions':
        return Colors.purple;
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }
}

class ForumPost {
  final String id;
  final String title;
  final String content;
  final String author;
  final String authorAvatar;
  final String category;
  final DateTime timestamp;
  final int likes;
  final int comments;
  final bool isPinned;

  ForumPost({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.authorAvatar,
    required this.category,
    required this.timestamp,
    required this.likes,
    required this.comments,
    required this.isPinned,
  });
}

class Comment {
  final String id;
  final String content;
  final String author;
  final String authorAvatar;
  final DateTime timestamp;
  final int likes;

  Comment({
    required this.id,
    required this.content,
    required this.author,
    required this.authorAvatar,
    required this.timestamp,
    required this.likes,
  });
}
