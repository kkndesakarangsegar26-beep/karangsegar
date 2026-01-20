import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ProfilSection extends StatefulWidget {
  const ProfilSection({super.key});

  @override
  State<ProfilSection> createState() => _ProfilSectionState();
}

class _ProfilSectionState extends State<ProfilSection> {
  static const LatLng _desaLocation = LatLng(-6.1254489, 107.2268249);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profil Desa Karangsegar',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Desa Karangsegar terletak di Kecamatan Pebayuran, Kabupaten Bekasi. '
                'Wilayah ini merupakan bagian dari dataran rendah Kabupaten Bekasi yang strategis dengan potensi pertanian dan kemasyarakatan yang kuat.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 30),

              Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  _buildInfoCard('Penduduk', '5.240 Jiwa', Icons.groups),
                  _buildInfoCard('Wilayah', '3 Dusun', Icons.home_work),
                  _buildInfoCard('Ketinggian', '4 mdpl', Icons.terrain),
                ],
              ),
              
              const SizedBox(height: 40),
              const Text(
                'Lokasi Geografis',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              
              Container(
                height: 500,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _desaLocation,
                    zoom: 15.0,
                  ),
                  markers: {
                    Marker(
                      markerId: MarkerId('desa_karangsegar'),
                      position: _desaLocation,
                      infoWindow: InfoWindow(
                        title: 'Desa Karangsegar',
                        snippet: 'Kec. Pebayuran, Kab. Bekasi',
                      ),
                    ),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.green.shade100),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.green[700], size: 40),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}