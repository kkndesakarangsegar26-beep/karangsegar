import 'package:flutter/material.dart';

class PotensiSection extends StatelessWidget {
  const PotensiSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Potensi Desa',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: const [
              _PotensiCard(
                title: 'Pertanian',
                desc: 'Padi, sayuran, dan hasil tani lokal.',
                icon: Icons.grass,
              ),
              _PotensiCard(
                title: 'UMKM',
                desc: 'Usaha rumahan dan kerajinan.',
                icon: Icons.store,
              ),
              _PotensiCard(
                title: 'Perikanan',
                desc: 'Budidaya ikan air tawar.',
                icon: Icons.set_meal,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PotensiCard extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;

  const _PotensiCard({
    required this.title,
    required this.desc,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(0.08),
          )
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.green),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(desc, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
