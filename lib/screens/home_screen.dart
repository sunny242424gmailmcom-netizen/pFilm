import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../services/video_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final videoService = Provider.of<VideoService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('pFilm AI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.redAccent)),
        actions: [IconButton(icon: const Icon(Icons.settings), onPressed: () => context.push('/settings'))],
      ),
      body: videoService.videos.isEmpty
          ? const Center(child: Text('No creations yet.\nTap + to create one!', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 18)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: videoService.videos.length,
              itemBuilder: (context, index) {
                final item = videoService.videos[index];
                final isImage = item['type'] == 'image';
                return Card(
                  color: const Color(0xFF1A1A2E),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.grey[800], image: isImage ? DecorationImage(image: NetworkImage(item['url']), fit: BoxFit.cover) : null),
                      child: isImage ? null : const Icon(Icons.play_circle_fill, size: 40, color: Colors.redAccent),
                    ),
                    title: Text(item['title'] ?? 'Untitled', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    subtitle: Text(item['description'] ?? '', style: const TextStyle(color: Colors.white70), maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      if (isImage) {
                        // Open image in browser or full screen
                        showDialog(context: context, builder: (_) => Dialog(child: InteractiveViewer(child: Image.network(item['url']))));
                      }
                    },
                    onLongPress: () {
                      videoService.deleteVideo(item['id']);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(onPressed: () => context.push('/create'), backgroundColor: Colors.redAccent, child: const Icon(Icons.add, color: Colors.white)),
    );
  }
}
