import 'package:flutter/material.dart';

import '../models/service_item.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_badge.dart';
import '../widgets/service_card.dart';
import '../widgets/state_views.dart';
import 'detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _api = ApiService();
  final _searchCtrl = TextEditingController();

  List<ServiceItem> _all = [];
  bool _loading = true;
  String? _error;
  String _query = '';
  String _category = 'Semua';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await _api.fetchServices();
      if (!mounted) return;
      setState(() {
        _all = data;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    }
  }

  List<String> get _categories =>
      ['Semua', ..._all.map((e) => e.category).toSet()];

  List<ServiceItem> get _filtered => _all.where((s) {
        final matchCat = _category == 'Semua' || s.category == _category;
        final q = _query.trim().toLowerCase();
        final matchQuery = q.isEmpty ||
            s.name.toLowerCase().contains(q) ||
            s.tagline.toLowerCase().contains(q) ||
            s.description.toLowerCase().contains(q);
        return matchCat && matchQuery;
      }).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dinda Eyelash'),
        actions: const [CartBadge(), SizedBox(width: 4)],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) return const LoadingView();
    if (_error != null) return ErrorView(message: _error!, onRetry: _load);
    if (_all.isEmpty) {
      return const EmptyView(
        title: 'Belum ada layanan',
        message: 'Katalog layanan masih kosong. Silakan cek kembali nanti.',
      );
    }

    final items = _filtered;
    return RefreshIndicator(
      color: AppColors.rose,
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          Text('Temukan gaya eyelash yang sesuai dengan kepribadianmu.',
              style: AppTheme.heading.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                  color: AppColors.muted)),
          const SizedBox(height: 14),
          TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Cari model, mis. Wispy, Volume...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchCtrl.clear();
                        setState(() => _query = '');
                      },
                    ),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final c in _categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: _category == c,
                      labelStyle: TextStyle(
                          color: _category == c ? Colors.white : AppColors.ink),
                      onSelected: (_) => setState(() => _category = c),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: EmptyView(
                icon: Icons.search_off,
                title: 'Layanan tidak ditemukan',
                message: 'Coba kata kunci atau kategori lain.',
              ),
            )
          else
            for (final s in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ServiceCard(
                  service: s,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => DetailScreen(service: s))),
                ),
              ),
        ],
      ),
    );
  }
}
