import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      color: Colors.green[100],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text(
            'Selamat Datang di Desa Karangsegar',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text(
            'Desa Mandiri, Maju, dan Sejahtera',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
