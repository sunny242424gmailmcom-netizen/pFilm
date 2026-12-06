
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color black = Color(0xFF080808);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: black,
        elevation: 0,
        title: const Text(
          'pFilm',
          style: TextStyle(
            color: gold,
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_outline, color: gold),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Your Imagination',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Turn your ideas into cinematic videos with AI.',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 30),

            _featureCard(
              icon: Icons.movie_creation_outlined,
              title: 'Text to Video',
              subtitle: 'Create videos from your text prompts',
              onTap: () {},
            ),

            const SizedBox(height: 18),

            _featureCard(
              icon: Icons.image_outlined,
              title: 'Image to Video',
              subtitle: 'Transform your images into videos',
              onTap: () {},
            ),

            const SizedBox(height: 30),

            const Text(
              'Your Creations',
              style: TextStyle(
                color: gold,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFF171717),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: gold.withOpacity(0.3)),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.video_library_outlined,
                    color: gold,
                    size: 45,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No videos created yet',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF171717),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: gold, width: 0.8),
        ),
        child: Row(
          children: [
            Icon(icon, color: gold, size: 42),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: gold,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: gold, size: 17),
          ],
        ),
      ),
    );
  }
}
