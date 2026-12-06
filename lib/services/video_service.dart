

import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class VideoService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  /// Pick video from gallery
  Future<XFile?> pickVideo() async {
    try {
      return await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 10),
      );
    } catch (e) {
      throw Exception('Video selection failed: $e');
    }
  }

  /// Record video using camera
  Future<XFile?> recordVideo() async {
    try {
      return await _picker.pickVideo(
        source: ImageSource.camera,
        maxDuration: const Duration(minutes: 10),
      );
    } catch (e) {
      throw Exception('Video recording failed: $e');
    }
  }

  /// Upload video to Firebase Storage
  Future<String> uploadVideo({
    required String userId,
    required XFile video,
  }) async {
    try {
      final file = File(video.path);

      if (!await file.exists()) {
        throw Exception('Video file not found');
      }

      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${video.name}';

      final ref = _storage
          .ref()
          .child('videos')
          .child(userId)
          .child(fileName);

      final task = await ref.putFile(
        file,
        SettableMetadata(contentType: 'video/mp4'),
      );

      return await task.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Video upload failed: $e');
    }
  }

  /// Delete uploaded video
  Future<void> deleteVideo(String videoUrl) async {
    try {
      await _storage.refFromURL(videoUrl).delete();
    } catch (e) {
      throw Exception('Video deletion failed: $e');
    }
  }
}
