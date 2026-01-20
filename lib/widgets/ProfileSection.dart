import 'package:flutter/material.dart';

class ProfilSection extends StatelessWidget {
  const ProfilSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Profil Desa Karangsegar',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),

          SizedBox(
            width: width > 900 ? 900 : double.infinity,
            child: const Text(
              'Desa Karangsegar merupakan salah satu desa yang berada di '
              'Kecamatan Pebayuran, Kabupaten Bekasi. Desa ini dikenal '
              'sebagai desa agraris dengan mayoritas penduduk bermata '
              'pencaharian di sektor pertanian dan usaha mikro kecil '
              'menengah (UMKM).\n\n'
              'Dengan semangat gotong royong dan kebersamaan, Pemerintah '
              'Desa Karangsegar berkomitmen untuk memberikan pelayanan '
              'terbaik kepada masyarakat serta mendorong pembangunan desa '
              'yang transparan, inovatif, dan berkelanjutan.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
}
