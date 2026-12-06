import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class VideoService extends ChangeNotifier {
  static const String replicateApiUrl = 'https://api.replicate.com/v1/predictions';
  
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

  Future<void> generateVideoFromText(String prompt) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final apiKey = prefs.getString('replicate_api_key') ?? '';

      if (apiKey.isEmpty) {
        throw Exception('API key not set. Please add in Settings.');
      }

      // Using Stable Video Diffusion model
      final response = await http.post(
        Uri.parse(replicateApiUrl),
        headers: {
          'Authorization': 'Token $apiKey',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'version': '3f0457e4619daac51203dedb472816fd4af51f3149fa7a9e0b5ffcf1b8172438',
          'input': {
            'prompt': prompt,
            'num_frames': 14,
            'fps': 8,
          },
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        final predictionId = data['id'];
        
        // Poll for result
        await _pollPrediction(predictionId, prompt);
      } else {
        throw Exception('Failed to start generation: ${response.body}');
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generateVideoFromImage(String imageUrl, String prompt) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final apiKey = prefs.getString('replicate_api_key') ?? '';

      if (apiKey.isEmpty) {
        throw Exception('API key not set. Please add in Settings.');
      }

      final response = await http.post(
        Uri.parse(replicateApiUrl),
        headers: {
          'Authorization': 'Token $apiKey',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'version': '3f0457e4619daac51203dedb472816fd4af51f3149fa7a9e0b5ffcf1b8172438',
          'input': {
            'input_image': imageUrl,
            'prompt': prompt,
            'num_frames': 14,
            'fps': 8,
          },
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        final predictionId = data['id'];
        await _pollPrediction(predictionId, prompt);
      } else {
        throw Exception('Failed to start generation: ${response.body}');
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _pollPrediction(String predictionId, String prompt) async {
    final prefs = await SharedPreferences.getInstance();
    final apiKey = prefs.getString('replicate_api_key') ?? '';

    for (int i = 0; i < 60; i++) {
      await Future.delayed(const Duration(seconds: 5));

      final response = await http.get(
        Uri.parse('$replicateApiUrl/$predictionId'),
        headers: {'Authorization': 'Token $apiKey'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final status = data['status'];

        if (status == 'succeeded') {
          final videoUrl = data['output'];
          final video = {
            'id': predictionId,
            'title': prompt.length > 50 ? '${prompt.substring(0, 50)}...' : prompt,
            'description': prompt,
            'url': videoUrl is List ? videoUrl.first : videoUrl,
            'createdAt': DateTime.now().toIso8601String(),
          };
          _videos.insert(0, video);
          await _saveVideos();
          return;
        } else if (status == 'failed') {
          throw Exception('Video generation failed');
        }
      }
    }
    throw Exception('Generation timed out');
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
