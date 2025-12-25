import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/kemeja_provider.dart';
import '../providers/favorite_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final kemejaProvider = context.read<KemejaProvider>();
    final favoriteProvider = context.read<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // User Info
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.pink.withOpacity(0.1),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.pink,
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        themeProvider.userName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Pengguna Aplikasi'),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    _showEditNameDialog(context, themeProvider);
                  },
                ),
              ],
            ),
          ),

          // Appearance Section
          const _SectionHeader(title: 'Tampilan'),
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Aktifkan mode gelap'),
            secondary: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
          ),

          // Data Section
          const _SectionHeader(title: 'Data'),
          ListTile(
            leading: const Icon(Icons.refresh),
            title: const Text('Refresh Data'),
            subtitle: const Text('Muat ulang semua data'),
            onTap: () async {
              await kemejaProvider.refresh();
              await favoriteProvider.loadFavorites();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Data berhasil di-refresh'),
                  ),
                );
              }
            },
          ),

          // About Section
          const _SectionHeader(title: 'Tentang'),
          const ListTile(
            leading: Icon(Icons.info),
            title: Text('Versi Aplikasi'),
            subtitle: Text('1.0.0'),
          ),

          const ListTile(
            leading: Icon(Icons.code),
            title: Text('Developer'),
            subtitle: Text('UAS Pemrograman Mobile 5A'),
          ),

          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Tentang Aplikasi'),
            subtitle: const Text('Informasi aplikasi'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Katalog Kemeja Wanita',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(
                  Icons.checkroom,
                  size: 50,
                  color: Colors.pink,
                ),
                children: [
                  const Text(
                    'Aplikasi katalog kemeja wanita dengan fitur:\n'
                        '• SQLite Database\n'
                        '• Provider State Management\n'
                        '• CRUD Operations\n'
                        '• Dark Mode\n'
                        '• Favorites System\n'
                        '• Search & Filter',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  void _showEditNameDialog(BuildContext context, ThemeProvider provider) {
    final controller = TextEditingController(text: provider.userName);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Nama'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Nama',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                provider.setUserName(controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.pink[700],
        ),
      ),
    );
  }
}