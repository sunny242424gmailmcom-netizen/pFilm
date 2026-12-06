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
  final _formKey = GlobalKey<FormState>();
  final _promptController = TextEditingController();
  String _mode = 'text'; // 'text' or 'image'
  String? _imageUrl;

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  Future<void> _generateVideo() async {
    if (!_formKey.currentState!.validate()) return;

    final videoService = Provider.of<VideoService>(context, listen: false);

    if (_mode == 'text') {
      await videoService.generateVideoFromText(_promptController.text.trim());
    } else {
      if (_imageUrl == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter an image URL')),
        );
        return;
      }
      await videoService.generateVideoFromImage(
        _imageUrl!,
        _promptController.text.trim(),
      );
    }

    if (mounted) {
      if (videoService.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(videoService.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Video generation started! Check home screen.'),
            backgroundColor: Colors.green,
          ),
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
        title: const Text('Create AI Video'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Icon(
                Icons.auto_awesome,
                size: 80,
                color: Colors.redAccent,
              ),
              const SizedBox(height: 10),
              const Text(
                'AI Video Generator',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              // Mode Selector
              Card(
                color: const Color(0xFF1A1A2E),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Text to Video'),
                          selected: _mode == 'text',
                          onSelected: (selected) {
                            setState(() => _mode = 'text');
                          },
                          selectedColor: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Image to Video'),
                          selected: _mode == 'image',
                          onSelected: (selected) {
                            setState(() => _mode = 'image');
                          },
                          selectedColor: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Prompt Input
              TextFormField(
                controller: _promptController,
                style: const TextStyle(color: Colors.white),
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Describe your video',
                  labelStyle: const TextStyle(color: Colors.white70),
                  hintText: 'A cat dancing in space...',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.description, color: Colors.redAccent),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF1A1A2E),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a prompt';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Image URL (only for image mode)
              if (_mode == 'image')
                TextFormField(
                  onChanged: (value) => _imageUrl = value,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Image URL',
                    labelStyle: const TextStyle(color: Colors.white70),
                    hintText: 'https://example.com/image.jpg',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(Icons.image, color: Colors.redAccent),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF1A1A2E),
                  ),
                ),
              const SizedBox(height: 30),
              // Generate Button
              ElevatedButton.icon(
                onPressed: videoService.isLoading ? null : _generateVideo,
                icon: const Icon(Icons.auto_awesome),
                label: Text(videoService.isLoading ? 'Generating...' : 'Generate Video'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              if (videoService.isLoading) ...[
                const SizedBox(height: 20),
                const LinearProgressIndicator(),
                const SizedBox(height: 10),
                const Text(
                  'This may take 1-2 minutes...',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
