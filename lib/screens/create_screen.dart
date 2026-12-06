

import 'package:flutter/material.dart';
import '../services/video_service.dart';

class CreateScreen extends StatefulWidget {
  final bool imageMode;

  const CreateScreen({
    super.key,
    this.imageMode = false,
  });

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final TextEditingController promptController =
      TextEditingController();

  String quality = '1080p';
  String duration = '5 seconds';
  String ratio = '9:16';
  String style = 'Realistic';

  bool music = true;
  bool loading = false;

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  Future<void> generateVideo() async {
    if (promptController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please write your video prompt first.'),
        ),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final jobId = await VideoService.createVideo(
        prompt: promptController.text.trim(),
        quality: quality,
        duration: duration,
        aspectRatio: ratio,
        style: style,
        music: music,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video request submitted: $jobId')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  Widget settingDropdown(
    String title,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: value,
        dropdownColor: const Color(0xFF17131B),
        decoration: InputDecoration(
          labelText: title,
          filled: true,
          fillColor: const Color(0xFF17131B),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        items: options.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.imageMode ? 'Image to Video' : 'Create Video',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Describe Your Video',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Write your imagination in Hindi or English.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: promptController,
            minLines: 5,
            maxLines: 9,
            decoration: InputDecoration(
              hintText:
                  'Example: A beautiful couple dancing at an Indian wedding...',
              filled: true,
              fillColor: const Color(0xFF17131B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Video Settings',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFFD4AF37),
            ),
          ),
          const SizedBox(height: 15),

          settingDropdown(
            'Video Quality',
            quality,
            ['720p', '1080p', '4K'],
            (v) => setState(() => quality = v!),
          ),

          settingDropdown(
            'Video Duration',
            duration,
            [
              '5 seconds',
              '10 seconds',
              '15 seconds',
              '30 seconds',
              '60 seconds',
            ],
            (v) => setState(() => duration = v!),
          ),

          settingDropdown(
            'Video Ratio',
            ratio,
            ['9:16', '16:9', '1:1', '4:5'],
            (v) => setState(() => ratio = v!),
          ),

          settingDropdown(
            'Video Style',
            style,
            [
              'Realistic',
              'Cinematic',
              'Bollywood',
              'Anime',
              '3D',
            ],
            (v) => setState(() => style = v!),
          ),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Background Music'),
            value: music,
            activeColor: const Color(0xFFD4AF37),
            onChanged: (v) {
              setState(() => music = v);
            },
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF37),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: loading ? null : generateVideo,
              icon: loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.black,
                      ),
                    )
                  : const Icon(Icons.auto_awesome),
              label: Text(
                loading ? 'Please Wait...' : 'Generate Video',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Available video quality and duration depend on the connected AI model.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
