import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/transaction_provider.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Keranjang yang belum di-checkout akan dikosongkan.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Keluar')),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;
    context.read<CartProvider>().clear();
    context.read<TransactionProvider>().clear();
    await AuthService().signOut(); // AuthGate otomatis kembali ke Login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Akun')),
      body: StreamBuilder<User?>(
        stream: AuthService().userChanges,
        builder: (context, snapshot) {
          final user = snapshot.data ?? AuthService().currentUser;
          final name = (user?.displayName?.isNotEmpty ?? false)
              ? user!.displayName!
              : 'Pelanggan';
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.rose,
                        child: Text(name.substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name,
                                style: AppTheme.heading.copyWith(fontSize: 18)),
                            Text(user?.email ?? '-',
                                style:
                                    const TextStyle(color: AppColors.muted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Card(
                child: Column(
                  children: [
                    ListTile(
                      leading:
                          Icon(Icons.place_outlined, color: AppColors.rose),
                      title: Text('Lokasi Studio'),
                      subtitle: Text('Jl. H. Ibrahim, Kota Jambi'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading:
                          Icon(Icons.schedule_outlined, color: AppColors.rose),
                      title: Text('Jam Operasional'),
                      subtitle: Text(
                          'Senin–Jumat 10.00–22.00 WIB\nSabtu–Minggu 10.00–23.30 WIB'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.chat_outlined, color: AppColors.rose),
                      title: Text('WhatsApp'),
                      subtitle: Text('+62 831-3614-9643'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.camera_alt_outlined,
                          color: AppColors.rose),
                      title: Text('Instagram'),
                      subtitle: Text('@dindaeyelashh9'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout),
                label: const Text('Keluar (Logout)'),
              ),
            ],
          );
        },
      ),
    );
  }
}
