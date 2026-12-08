import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/transaction_provider.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/state_views.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tx = context.watch<TransactionProvider>();

    Widget body;
    if (tx.loading) {
      body = const LoadingView(message: 'Memuat riwayat...');
    } else if (tx.records.isEmpty) {
      body = const EmptyView(
        icon: Icons.receipt_long_outlined,
        title: 'Belum ada transaksi',
        message: 'Booking yang sudah kamu buat akan muncul di sini.',
      );
    } else {
      body = ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        itemCount: tx.records.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final r = tx.records[i];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              title: Text(r.code,
                  style: AppTheme.heading.copyWith(fontSize: 15.5)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                    '${tanggalJam(r.createdAt)}  ·  ${rupiah(r.total)}',
                    style: const TextStyle(fontSize: 12.5)),
              ),
              trailing: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.rose.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(r.status,
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.roseDark,
                        fontWeight: FontWeight.w600)),
              ),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                for (final item in r.items)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${item.name} × ${item.quantity}'),
                        Text(rupiah(item.subtotal)),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                Text('Jadwal: ${tanggalJam(r.schedule)} WIB',
                    style: const TextStyle(color: AppColors.muted)),
                Text('Pemesan: ${r.customerName} (${r.phone})',
                    style: const TextStyle(color: AppColors.muted)),
                Text('Pembayaran: ${r.paymentMethod}',
                    style: const TextStyle(color: AppColors.muted)),
                if (r.note.isNotEmpty)
                  Text('Catatan: ${r.note}',
                      style: const TextStyle(color: AppColors.muted)),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: body,
    );
  }
}
