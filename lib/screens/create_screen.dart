import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../services/video_service.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _promptController = TextEditingController();

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  Future<void> _generateImage() async {
    if (_promptController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a prompt')),
      );
      return;
    }

    final videoService = Provider.of<VideoService>(context, listen: false);
    await videoService.generateImageFromText(_promptController.text.trim());

    if (mounted) {
      if (videoService.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(videoService.errorMessage!), backgroundColor: Colors.red),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Image generated successfully!'), backgroundColor: Colors.green),
        );
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final videoService = Provider.of<VideoService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create AI Image'),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.auto_awesome, size: 80, color: Colors.redAccent),
            const SizedBox(height: 10),
            const Text('AI Image Generator', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            const Text('100% Free - No API Key Needed', textAlign: TextAlign.center, style: TextStyle(color: Colors.greenAccent)),
            const SizedBox(height: 30),
            TextField(
              controller: _promptController,
              style: const TextStyle(color: Colors.white),
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Describe your image',
                labelStyle: const TextStyle(color: Colors.white70),
                hintText: 'A futuristic city at sunset...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.description, color: Colors.redAccent),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: const Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: videoService.isLoading ? null : _generateImage,
              icon: const Icon(Icons.auto_awesome),
              label: Text(videoService.isLoading ? 'Generating...' : 'Generate Image'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            if (videoService.isLoading) ...[
              const SizedBox(height: 20),
              const LinearProgressIndicator(),
              const SizedBox(height: 10),
              const Text('Generating image...', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
            ],
          ],
        ),
      ),
    );
  }
}
