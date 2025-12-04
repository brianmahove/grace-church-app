// services/history_service.dart
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryService {
  static const String _progressKey = 'video_progress';

  Future<void> saveVideoProgress(String videoId, double progress) async {
    final prefs = await SharedPreferences.getInstance();
    final progressData = prefs.getString(_progressKey) ?? '{}';

    // Parse existing progress
    final progressMap = Map<String, dynamic>.from(
      compute<String, Map<String, dynamic>>(_parseJson, progressData)
          as Map<dynamic, dynamic>,
    );

    // Update progress
    progressMap[videoId] = {
      'progress': progress,
      'lastWatched': DateTime.now().toIso8601String(),
    };

    // Save back
    await prefs.setString(
      _progressKey,
      compute(_stringifyJson, progressMap) as String,
    );
  }

  double getVideoProgress(String videoId) {
    // In a real app, this would load from SharedPreferences
    // For mock, return random progress for some videos
    final mockProgress = {'1': 0.3, '2': 0.8, '3': 0.0, '4': 0.5};
    return mockProgress[videoId] ?? 0.0;
  }

  static Map<String, dynamic> _parseJson(String json) {
    try {
      return jsonDecode(json) as Map<String, dynamic>;
    } catch (e) {
      return {};
    }
  }

  static String _stringifyJson(Map<String, dynamic> map) {
    return jsonEncode(map);
  }
}
