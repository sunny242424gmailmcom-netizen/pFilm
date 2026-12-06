import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VideoService extends ChangeNotifier {
  List<Map<String, dynamic>> _videos = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Map<String, dynamic>> get videos => _videos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  VideoService() {
    _loadSavedVideos();
  }

  Future<void> _loadSavedVideos() async {
    final prefs = await SharedPreferences.getInstance();
    final videosJson = prefs.getStringList('videos') ?? [];
    _videos = videosJson
        .map((e) => Map<String, dynamic>.from(json.decode(e)))
        .toList();
    notifyListeners();
  }

  Future<void> _saveVideos() async {
    final prefs = await SharedPreferences.getInstance();
    final videosJson = _videos.map((e) => json.encode(e)).toList();
    await prefs.setStringList('videos', videosJson);
  }

  // 100% FREE Image Generation (Pollinations API - No Key Needed)
  Future<void> generateImageFromText(String prompt) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Pollinations free API URL
      final encodedPrompt = Uri.encodeComponent(prompt);
      final imageUrl = 'https://image.pollinations.ai/prompt/$encodedPrompt?width=512&height=512&nologo=true';

      final image = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': prompt.length > 50 ? '${prompt.substring(0, 50)}...' : prompt,
        'description': prompt,
        'url': imageUrl,
        'type': 'image', // Mark as image
        'createdAt': DateTime.now().toIso8601String(),
      };
      
      _videos.insert(0, image);
      await _saveVideos();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteVideo(String id) async {
    _videos.removeWhere((v) => v['id'] == id);
    await _saveVideos();
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
