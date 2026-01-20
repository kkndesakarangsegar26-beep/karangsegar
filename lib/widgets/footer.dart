import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green[700],
      padding: const EdgeInsets.all(16),
      child: const Center(
        child: Text(
          '© 2026 Desa Karangsegar',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
