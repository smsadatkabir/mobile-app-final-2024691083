import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F2),
      appBar: AppBar(
        title: const Text(
          'About TasteTrail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFFF9F2),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 75,
                backgroundImage: AssetImage('assets/images/Sadat.jpg'),
              ),
              const SizedBox(height: 20),
              const Text(
                'TasteTrail',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF8A3D),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Recipe Explorer App',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 28),
              _infoCard(
                icon: Icons.person,
                title: 'Student Name',
                value: 'KABIR S M SADAT',
              ),
              _infoCard(
                icon: Icons.badge,
                title: 'Student ID',
                value: '2024691083',
              ),
              _infoCard(
                icon: Icons.restaurant_menu,
                title: 'Application',
                value: 'TasteTrail',
              ),
              const SizedBox(height: 20),
              const Text(
                'Discover recipes, explore different cuisines, '
                'and save your favorite meals with TasteTrail.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.6),
              ),
              const SizedBox(height: 25),
              const Text(
                'Developed with Flutter',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFF8A3D)),
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
