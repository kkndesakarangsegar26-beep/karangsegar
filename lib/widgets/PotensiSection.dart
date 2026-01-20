import 'package:flutter/material.dart';

class PotensiSection extends StatelessWidget {
  const PotensiSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          const Text(
            'Potensi Desa',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: const [
              PotensiCard(title: 'Pertanian'),
              PotensiCard(title: 'UMKM'),
              PotensiCard(title: 'Wisata'),
            ],
          ),
        ],
      ),
    );
  }
}

class PotensiCard extends StatelessWidget {
  final String title;
  const PotensiCard({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.green[50],
      ),
      child: Column(
        children: [
          Icon(Icons.eco, size: 48, color: Colors.green[700]),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }


}
