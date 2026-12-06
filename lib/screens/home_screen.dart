
import 'package:flutter/material.dart';
import 'create_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeBody(),
    CreateScreen(),
    MyVideosScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'pFilm',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Color(0xFFD4AF37),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() => selectedIndex = 3);
            },
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF17131B),
        indicatorColor: const Color(0xFF493817),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_creation_outlined),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.video_library_outlined),
            label: 'My Videos',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF493817),
                Color(0xFF17131B),
                Color(0xFF351020),
              ],
            ),
            border: Border.all(
              color: const Color(0xFFD4AF37),
            ),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR AI VIDEO STUDIO',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Imagine it.\nCreate it with pFilm.',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Turn your imagination into cinematic videos.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Text(
          'Create Something Amazing',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        FeatureCard(
          icon: Icons.text_fields,
          title: 'Text to Video',
          subtitle: 'Create videos using your prompt',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateScreen(),
            ),
          ),
        ),
        FeatureCard(
          icon: Icons.image_outlined,
          title: 'Image to Video',
          subtitle: 'Turn your photos into videos',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateScreen(imageMode: true),
            ),
          ),
        ),
        FeatureCard(
          icon: Icons.auto_awesome,
          title: 'AI Dance & Stories',
          subtitle: 'Wedding, dance, romance and more',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateScreen(),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Free AI Video Studio',
          style: TextStyle(
            color: Color(0xFFD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Create amazing videos with pFilm. '
          'Generation will be available after connecting the AI server.',
          style: TextStyle(color: Colors.white70),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF17131B),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF382B16),
          child: Icon(
            icon,
            color: const Color(0xFFD4AF37),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Color(0xFFD4AF37),
        ),
      ),
    );
  }
}

class MyVideosScreen extends StatelessWidget {
  const MyVideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.video_library_outlined,
            size: 65,
            color: Color(0xFFD4AF37),
          ),
          SizedBox(height: 16),
          Text(
            'My Creations',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your generated videos will appear here.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

