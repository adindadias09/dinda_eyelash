import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/service_item.dart';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

/// Mengambil katalog layanan dari REST API (JSON).
///
/// GANTI `servicesUrl` dengan URL raw GitHub milik Anda setelah
/// folder `api_data/` di-push ke repositori (lihat README).
class ApiService {
  static const String servicesUrl =
      'https://raw.githubusercontent.com/USERNAME_GITHUB/dinda_eyelash/main/api_data/services.json';

  Future<List<ServiceItem>> fetchServices() async {
    try {
      final response = await http
          .get(Uri.parse(servicesUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw ApiException(
            'Server merespons dengan kode ${response.statusCode}.');
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      final list = decoded is Map<String, dynamic> ? decoded['services'] : decoded;
      if (list is! List) {
        throw const ApiException('Format data dari server tidak dikenali.');
      }
      return list
          .map((e) => ServiceItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException('Koneksi terlalu lama. Periksa jaringan Anda.');
    } on SocketException {
      throw const ApiException(
          'Tidak ada koneksi internet. Periksa jaringan Anda.');
    } on http.ClientException {
      throw const ApiException(
          'Tidak ada koneksi internet. Periksa jaringan Anda.');
    } on FormatException {
      throw const ApiException('Data dari server tidak valid.');
    } on TypeError {
      throw const ApiException('Struktur data dari server tidak sesuai.');
    }
  }
}
