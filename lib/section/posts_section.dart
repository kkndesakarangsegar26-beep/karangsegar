import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';

class PostsSection extends StatelessWidget {
  const PostsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===============================
          // ANNOUNCEMENT
          // ===============================
          const Text(
            'Pengumuman / Event',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          FutureBuilder<List<Map<String, dynamic>>>(
            future: Supabase.instance.client
                .from('announcements')
                .select()
                .gte(
                  'expired_at',
                  DateTime.now().toIso8601String(),
                )
                .order('created_at', ascending: false),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return const Text(
                  'Gagal memuat pengumuman.',
                  style: TextStyle(color: Colors.red),
                );
              }

              final data = snapshot.data ?? [];

              if (data.isEmpty) {
                return const Text(
                  'Tidak ada pengumuman aktif.',
                  style: TextStyle(color: Colors.grey),
                );
              }

              return Column(
                children: data.map((a) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    color: Colors.orange.shade50,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.campaign,
                        color: Colors.orange,
                      ),
                      title: Text(
                        a['content'],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        'Berlaku sampai ${a['expired_at'].toString().split('T')[0]}',
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 50),

          // ===============================
          // BERITA
          // ===============================
          const Text(
            'Informasi & Berita Desa',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),

          FutureBuilder<List<Map<String, dynamic>>>(
            future: Supabase.instance.client
                .from('posts')
                .select()
                .order('created_at', ascending: false),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (snapshot.hasError) {
                return const Text(
                  'Gagal memuat berita.',
                  style: TextStyle(color: Colors.red),
                );
              }

              final data = snapshot.data ?? [];

              if (data.isEmpty) {
                return const Text(
                  'Belum ada berita yang dipublikasikan.',
                );
              }

              return Column(
                children: data.map((post) {
                  final date = DateTime.parse(post['created_at']);
                  final formattedDate =
                      DateFormat('dd MMM yyyy').format(date);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 20),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ===== IMAGE =====
                        if (post['image_url'] != null &&
                            post['image_url'].toString().isNotEmpty)
                          Image.network(
                            post['image_url'],
                            width: double.infinity,
                            height: isMobile ? 180 : 240,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const SizedBox.shrink(),
                          ),

                        // ===== CONTENT =====
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post['title'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),

                              Text(
                                formattedDate,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 10),

                              Text(
                                post['content'],
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.black87,
                                  height: 1.5,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {
                                    // nanti ke halaman detail
                                  },
                                  child: const Text('Baca selengkapnya'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
