import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/transaction_record.dart';
import '../providers/cart_provider.dart';
import '../providers/transaction_provider.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import 'success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  static const _paymentMethods = [
    'Bayar di Studio (Tunai)',
    'Transfer Bank',
    'QRIS / E-Wallet',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  DateTime? _date;
  TimeOfDay? _time;
  String? _payment;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl.text = AuthService().currentUser?.displayName ?? '';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _dateCtrl.dispose();
    _timeCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  DateTime _combine() =>
      DateTime(_date!.year, _date!.month, _date!.day, _time!.hour, _time!.minute);

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateCtrl.text = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(picked);
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? const TimeOfDay(hour: 13, minute: 0),
    );
    if (picked != null) {
      setState(() {
        _time = picked;
        _timeCtrl.text =
            '${picked.hour.toString().padLeft(2, '0')}.${picked.minute.toString().padLeft(2, '0')} WIB';
      });
    }
  }

  String? _validateName(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Nama pemesan wajib diisi';
    if (s.length < 3) return 'Nama minimal 3 karakter';
    return null;
  }

  String? _validatePhone(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Nomor HP/WhatsApp wajib diisi';
    if (!RegExp(r'^\d+$').hasMatch(s)) return 'Nomor hanya boleh berisi angka';
    if (!RegExp(r'^(08|628)\d{7,12}$').hasMatch(s)) {
      return 'Format: 08xxxxxxxxxx atau 628xxxxxxxxxx';
    }
    return null;
  }

  String? _validateDate(String? v) =>
      (v == null || v.isEmpty) ? 'Tanggal kedatangan wajib dipilih' : null;

  /// Jam operasional: Senin–Jumat 10.00–22.00, Sabtu–Minggu 10.00–23.30 WIB.
  String? _validateTime(String? v) {
    if (v == null || v.isEmpty) return 'Jam kedatangan wajib dipilih';
    if (_date == null || _time == null) return null;
    final dt = _combine();
    if (dt.isBefore(DateTime.now())) return 'Jadwal tidak boleh di masa lalu';
    final weekend =
        dt.weekday == DateTime.saturday || dt.weekday == DateTime.sunday;
    final minutes = _time!.hour * 60 + _time!.minute;
    final close = weekend ? 23 * 60 + 30 : 22 * 60;
    if (minutes < 10 * 60 || minutes > close) {
      return 'Di luar jam operasional (${weekend ? '10.00–23.30' : '10.00–22.00'} WIB)';
    }
    return null;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus(); // tutup keyboard
    if (!_formKey.currentState!.validate()) return; // cegah simpan jika tidak valid

    final cart = context.read<CartProvider>();
    final txProvider = context.read<TransactionProvider>();
    final user = AuthService().currentUser;
    if (user == null || cart.isEmpty) return;

    setState(() => _saving = true);
    try {
      final now = DateTime.now();
      final record = TransactionRecord(
        code: 'DE-${DateFormat('yyyyMMdd-HHmmss').format(now)}',
        userId: user.uid,
        createdAt: now,
        customerName: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        schedule: _combine(),
        note: _noteCtrl.text.trim(),
        paymentMethod: _payment!,
        total: cart.totalPrice,
        status: 'Menunggu Konfirmasi',
        items: cart.items
            .map((e) => BookingItem(
                name: e.service.name,
                price: e.service.price,
                quantity: e.quantity))
            .toList(),
      );

      await txProvider.add(record); // simpan permanen ke SQLite
      cart.clear();
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => SuccessScreen(record: record)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menyimpan pesanan. Coba lagi.')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Layanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ringkasan Pesanan',
                          style: AppTheme.heading.copyWith(fontSize: 17)),
                      const SizedBox(height: 8),
                      for (final item in cart.items)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text(
                                      '${item.service.name} × ${item.quantity}')),
                              Text(rupiah(item.subtotal)),
                            ],
                          ),
                        ),
                      const Divider(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                          Text(rupiah(cart.totalPrice),
                              style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                  color: AppColors.roseDark)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text('Data Pemesan',
                  style: AppTheme.heading.copyWith(fontSize: 17)),
              const SizedBox(height: 10),
              TextFormField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                    labelText: 'Nama pemesan',
                    prefixIcon: Icon(Icons.person_outline)),
                validator: _validateName,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                    labelText: 'Nomor HP / WhatsApp',
                    hintText: '08123456789',
                    prefixIcon: Icon(Icons.phone_outlined)),
                validator: _validatePhone,
              ),
              const SizedBox(height: 18),
              Text('Jadwal Kedatangan ke Studio',
                  style: AppTheme.heading.copyWith(fontSize: 17)),
              const SizedBox(height: 4),
              const Text(
                'Jl. H. Ibrahim, Kota Jambi · Sen–Jum 10.00–22.00, Sab–Min 10.00–23.30 WIB',
                style: TextStyle(fontSize: 12, color: AppColors.muted),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _dateCtrl,
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                    labelText: 'Tanggal',
                    prefixIcon: Icon(Icons.calendar_month_outlined)),
                validator: _validateDate,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _timeCtrl,
                readOnly: true,
                onTap: _pickTime,
                decoration: const InputDecoration(
                    labelText: 'Jam',
                    prefixIcon: Icon(Icons.schedule_outlined)),
                validator: _validateTime,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteCtrl,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                    labelText: 'Catatan (opsional)',
                    hintText: 'Mis. alergi lem, request panjang helai...',
                    alignLabelWithHint: true,
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(bottom: 44),
                      child: Icon(Icons.edit_note_outlined),
                    )),
              ),
              const SizedBox(height: 18),
              Text('Metode Pembayaran',
                  style: AppTheme.heading.copyWith(fontSize: 17)),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: _payment,
                decoration: const InputDecoration(
                    labelText: 'Pilih metode pembayaran',
                    prefixIcon: Icon(Icons.payments_outlined)),
                items: [
                  for (final m in _paymentMethods)
                    DropdownMenuItem(value: m, child: Text(m)),
                ],
                onChanged: (v) => setState(() => _payment = v),
                validator: (v) =>
                    v == null ? 'Metode pembayaran wajib dipilih' : null,
              ),
              const SizedBox(height: 26),
              FilledButton(
                onPressed: _saving ? null : _submit,
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.4, color: Colors.white))
                    : const Text('Konfirmasi Booking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
