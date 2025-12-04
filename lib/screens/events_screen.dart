import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'This Week', 'This Month', 'Upcoming'];

  final List<Event> _events = [
    Event(
      id: '1',
      title: 'Sunday Morning Service',
      date: DateTime.now().add(const Duration(days: 1)),
      time: '10:30 AM',
      location: 'Main Sanctuary',
      description: 'Join us for our weekly Sunday worship service.',
      rsvpCount: 125,
      imageUrl:
          'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=500',
      isFeatured: true,
    ),
    Event(
      id: '2',
      title: 'Youth Bible Study',
      date: DateTime.now().add(const Duration(days: 2)),
      time: '6:30 PM',
      location: 'Youth Center',
      description: 'Bible study for youth ages 13-18.',
      rsvpCount: 45,
      imageUrl:
          'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w-500',
      isFeatured: false,
    ),
    Event(
      id: '3',
      title: 'Women\'s Prayer Breakfast',
      date: DateTime.now().add(const Duration(days: 3)),
      time: '8:00 AM',
      location: 'Fellowship Hall',
      description: 'Monthly prayer breakfast for women.',
      rsvpCount: 68,
      imageUrl:
          'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=500',
      isFeatured: true,
    ),
    Event(
      id: '4',
      title: 'Men\'s Fellowship',
      date: DateTime.now().add(const Duration(days: 5)),
      time: '7:00 PM',
      location: 'Chapel',
      description: 'Monthly gathering for men.',
      rsvpCount: 52,
      imageUrl:
          'https://images.unsplash.com/photo-1520333789090-1afc82db536a?w=500',
      isFeatured: false,
    ),
    Event(
      id: '5',
      title: 'Community Outreach',
      date: DateTime.now().add(const Duration(days: 7)),
      time: '9:00 AM',
      location: 'Community Center',
      description: 'Serving our local community.',
      rsvpCount: 89,
      imageUrl:
          'https://images.unsplash.com/photo-1469571486292-0ba58a3f068b?w=500',
      isFeatured: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.calendar_today), onPressed: () {}),
        ],
      ),
      body: Column(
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

          // Calendar View Toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.list),
                    label: const Text('List View'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primaryContainer,
                      foregroundColor: Theme.of(
                        context,
                      ).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Calendar'),
                  ),
                ),
              ],
            ),
          ),

          // Events List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _events.length,
              itemBuilder: (context, index) {
                final event = _events[index];
                return _buildEventCard(context, event);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showRSVPDialog(context, _events[0]);
        },
        icon: const Icon(Icons.event_available),
        label: const Text('RSVP'),
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, Event event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          _showEventDetails(context, event);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                image: DecorationImage(
                  image: NetworkImage(event.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: event.isFeatured
                  ? Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'FEATURED',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    )
                  : null,
            ),

            // Event Details
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),

                  // Date and Time
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('EEE, MMM d, yyyy').format(event.date),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        event.time,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        event.location,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Description
                  Text(
                    event.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),

                  // RSVP and Actions
                  Row(
                    children: [
                      Chip(
                        label: Text('${event.rsvpCount} RSVPs'),
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.secondaryContainer,
                      ),
                      const Spacer(),
                      OutlinedButton(
                        onPressed: () {
                          _showRSVPDialog(context, event);
                        },
                        child: const Text('RSVP'),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () {
                          // Add to calendar
                        },
                        icon: const Icon(Icons.calendar_view_day_rounded),
                        tooltip: 'Add to Calendar',
                      ),
                      IconButton(
                        onPressed: () {
                          // Share event
                        },
                        icon: const Icon(Icons.share),
                        tooltip: 'Share',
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

  void _showEventDetails(BuildContext context, Event event) {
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
              child: SingleChildScrollView(
                controller: scrollController,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 60,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.outline,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Event Image
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(event.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text(
                        event.title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),

                      // Event Info
                      _buildDetailItem(
                        context,
                        icon: Icons.calendar_today,
                        title: 'Date',
                        value: DateFormat(
                          'EEEE, MMMM d, yyyy',
                        ).format(event.date),
                      ),
                      _buildDetailItem(
                        context,
                        icon: Icons.access_time,
                        title: 'Time',
                        value: event.time,
                      ),
                      _buildDetailItem(
                        context,
                        icon: Icons.location_on,
                        title: 'Location',
                        value: event.location,
                      ),
                      const SizedBox(height: 16),

                      // Description
                      Text(
                        'Description',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        event.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),

                      // RSVP Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _showRSVPDialog(context, event);
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('RSVP Now'),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Share Button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            // Share event
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Share Event'),
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(value, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showRSVPDialog(BuildContext context, Event event) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('RSVP for Event'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(event.title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                '${DateFormat('MMM d, yyyy').format(event.date)} • ${event.time}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              const Text('Number of attendees:'),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                initialValue: 1,
                items: List.generate(10, (index) => index + 1)
                    .map(
                      (count) => DropdownMenuItem(
                        value: count,
                        child: Text(
                          '$count ${count == 1 ? 'person' : 'people'}',
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {},
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              const Text('Any special requirements?'),
              const SizedBox(height: 8),
              TextFormField(
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter any special requirements...',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Submit RSVP
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('RSVP confirmed for ${event.title}')),
                );
              },
              child: const Text('Confirm RSVP'),
            ),
          ],
        );
      },
    );
  }
}

class Event {
  final String id;
  final String title;
  final DateTime date;
  final String time;
  final String location;
  final String description;
  final int rsvpCount;
  final String imageUrl;
  final bool isFeatured;

  Event({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.description,
    required this.rsvpCount,
    required this.imageUrl,
    required this.isFeatured,
  });
}
