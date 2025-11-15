import 'package:flutter/material.dart';

class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  bool isDarkMode = false;

  final contacts = [
    {'name': 'Andi Saputra', 'phone': '+62 812-1111-2222', 'status': 'Online'},
    {'name': 'Budi Santoso', 'phone': '+62 813-3333-4444', 'status': 'Offline'},
    {'name': 'Citra Lestari', 'phone': '+62 814-5555-6666', 'status': 'Away'},
    {'name': 'Dina Mawar', 'phone': '+62 815-7777-8888', 'status': 'Online'},
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Online':
        return Colors.green;
      case 'Away':
        return Colors.orange;
      case 'Offline':
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Color(0xFF020617) : Color(0xFFF3F4F6);
    final cardColor = isDarkMode ? Color(0xFF0F172A) : Colors.white;
    final textColor = isDarkMode ? Colors.white : Color(0xFF111827);

    return Scaffold(
      appBar: AppBar(
        title: Text('Soal 3 - Daftar Kontak'),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
            onPressed: () => setState(() => isDarkMode = !isDarkMode),
          ),
        ],
      ),
      backgroundColor: bgColor,
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return Card(
            color: cardColor,
            margin: EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: isDarkMode ? Colors.blueGrey : Color(0xFF4F46E5),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 13,
                      height: 13,
                      decoration: BoxDecoration(
                        color: _statusColor(c['status']!),
                        shape: BoxShape.circle,
                        border: Border.all(color: cardColor, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              title: Text(
                c['name']!,
                style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                '${c['phone']} • ${c['status']}',
                style: TextStyle(color: textColor.withOpacity(0.7)),
              ),
              trailing: IconButton(
                icon: Icon(Icons.call_rounded, color: Colors.green),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Memanggil ${c['name']}...')),
                  );
                },
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    backgroundColor: cardColor,
                    title: Text('Detail Kontak', style: TextStyle(color: textColor)),
                    content: Text(
                        'Nama: ${c['name']}\nNo HP: ${c['phone']}\nStatus: ${c['status']}',
                        style: TextStyle(color: textColor.withOpacity(0.9))),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: Text('Tutup')),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}