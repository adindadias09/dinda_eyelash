import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/transaction_record.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';

class SuccessScreen extends StatelessWidget {
  final TransactionRecord record;
  const SuccessScreen({super.key, required this.record});

  static const _waNumber = '6283136149643';

  String get _waMessage {
    final b = StringBuffer()
      ..writeln('Halo Dinda Eyelash, saya ingin konfirmasi booking.')
      ..writeln('Kode: ${record.code}')
      ..writeln('Nama: ${record.customerName}')
      ..writeln('Jadwal: ${tanggalJam(record.schedule)} WIB')
      ..writeln('Layanan:');
    for (final i in record.items) {
      b.writeln('- ${i.name} x${i.quantity}');
    }
    b.writeln('Total: ${rupiah(record.total)}');
    b.write('Pembayaran: ${record.paymentMethod}');
    return b.toString();
  }

  Future<void> _openWhatsApp(BuildContext context) async {
    final uri = Uri.https('wa.me', '/$_waNumber', {'text': _waMessage});
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Tidak dapat membuka WhatsApp.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Booking Berhasil'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.check_circle_rounded,
              size: 72, color: AppColors.rose),
          const SizedBox(height: 10),
          Text('Terima kasih, ${record.customerName}!',
              textAlign: TextAlign.center,
              style: AppTheme.heading.copyWith(fontSize: 22)),
          const SizedBox(height: 4),
          const Text('Pesananmu tersimpan. Konfirmasi jadwal via WhatsApp ya.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _row('Kode transaksi', record.code),
                  _row('Jadwal', '${tanggalJam(record.schedule)} WIB'),
                  _row('Pembayaran', record.paymentMethod),
                  _row('Status', record.status),
                  const Divider(height: 24),
                  for (final i in record.items)
                    _row('${i.name} × ${i.quantity}', rupiah(i.subtotal)),
                  const Divider(height: 24),
                  _row('Total bayar', rupiah(record.total), bold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => _openWhatsApp(context),
            icon: const Icon(Icons.chat_outlined),
            label: const Text('Konfirmasi via WhatsApp'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text('Kembali ke Beranda'),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
                child: Text(label,
                    style: TextStyle(
                        color: bold ? AppColors.ink : AppColors.muted,
                        fontWeight: bold ? FontWeight.w700 : FontWeight.w400))),
            const SizedBox(width: 12),
            Flexible(
              child: Text(value,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                      fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                      color: bold ? AppColors.roseDark : AppColors.ink)),
            ),
          ],
        ),
      );
}
