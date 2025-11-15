import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> categories = [
      {
        'icon': Icons.shopping_bag_rounded,
        'label': 'Produk',
        'color': const Color(0xFF6366F1),
      },
      {
        'icon': Icons.person_rounded,
        'label': 'Profil',
        'color': const Color(0xFFEC4899),
      },
      {
        'icon': Icons.message_rounded,
        'label': 'Pesan',
        'color': const Color(0xFF10B981),
      },
      {
        'icon': Icons.settings_rounded,
        'label': 'Pengaturan',
        'color': const Color(0xFFF59E0B),
      },
    ];

    final activities = [
      'Login terakhir 10 menit lalu',
      'Mengubah profil mahasiswa',
      'Menambahkan kontak baru',
      'Melihat detail produk',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Soal 4 - Dashboard')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE5E7EB), Color(0xFFF9FAFB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.count(
                    crossAxisCount: 4,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    children: categories.map((cat) {
                      final color = cat['color'] as Color;
                      final icon = cat['icon'] as IconData;
                      final label = cat['label'] as String;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  color.withOpacity(0.9),
                                  color.withOpacity(0.6),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: Icon(icon, color: Colors.white),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            label,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: const [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: Color(0xFF4F46E5),
                      child: Icon(
                        Icons.insights_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Selamat datang di Dashboard.\n'
                        'Ringkasan hari ini: 4 aktivitas terbaru, 8 produk aktif, 4 kontak penting.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              flex: 3,
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Text(
                        'Aktivitas Terakhir',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        itemCount: activities.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final act = activities[index];
                          return ListTile(
                            leading: const Icon(
                              Icons.history_rounded,
                              color: Color(0xFF4B5563),
                            ),
                            title: Text(act),
                            subtitle: const Text('Hari ini'),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Detail aktivitas: $act'),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}