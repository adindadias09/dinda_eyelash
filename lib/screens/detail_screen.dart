import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/service_item.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/cart_badge.dart';
import '../widgets/service_image.dart';

class DetailScreen extends StatelessWidget {
  final ServiceItem service;
  const DetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Layanan'),
        actions: const [CartBadge(), SizedBox(width: 4)],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          ServiceImage(
            url: service.imageUrl,
            height: 320,
            width: double.infinity,
            borderRadius: BorderRadius.circular(22),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            children: [
              Chip(
                label: Text(service.category),
                backgroundColor: Colors.white,
                visualDensity: VisualDensity.compact,
              ),
              if (service.tagline.isNotEmpty)
                Chip(
                  label: Text(service.tagline),
                  backgroundColor: AppColors.rose.withValues(alpha: 0.14),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(service.name, style: AppTheme.heading.copyWith(fontSize: 30)),
          const SizedBox(height: 6),
          Text(rupiah(service.price),
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.roseDark)),
          const SizedBox(height: 16),
          Text('Deskripsi', style: AppTheme.heading.copyWith(fontSize: 17)),
          const SizedBox(height: 6),
          Text(service.description,
              style: const TextStyle(height: 1.5, color: AppColors.ink)),
          const SizedBox(height: 12),
          const Text(
            'Harga dapat berubah sewaktu-waktu. Konfirmasi harga terbaru via WhatsApp sebelum booking.',
            style: TextStyle(fontSize: 12, color: AppColors.muted),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Tambah ke Keranjang'),
            onPressed: () {
              context.read<CartProvider>().add(service);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(
                    content: Text('${service.name} ditambahkan ke keranjang')));
            },
          ),
        ),
      ),
    );
  }
}
