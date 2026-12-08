# Dinda Eyelash — Aplikasi Booking Layanan Eyelash (Jambi)

| | |
|---|---|
| **Nama** | _Adinda Dias Salsabila_ |
| **NIM** | _701240088_ |
| **Kelas** | 5C Sistem Informasi — Pemrograman Mobile (SIF65005) |
| **Model aplikasi** | 3 — Layanan Jasa Harian (On-Demand) |
| **Objek studi kasus** | Dinda Eyelash, Jl. H. Ibrahim, Kota Jambi |
| **Package** | `id.ac.uinjambi.si5c.dinda_eyelash` |

**Video presentasi:** _(tempel tautan YouTube/Drive)_
**Unduh APK:** _(tempel tautan Google Drive)_

## Deskripsi
Aplikasi mobile Flutter untuk melihat 8 model eyelash + perawatan lainnya, memilih layanan,
dan booking jadwal kedatangan ke studio. Tema warna (`#E76D80`), tipografi serif, dan data
layanan/harga mengikuti website https://dindaeyelash9.blogspot.com.

## 7 Fitur Wajib
1. **Firebase Auth** — Login, Daftar, Logout; sesi otomatis via `StreamBuilder(authStateChanges)` (`screens/auth_gate.dart`).
2. **Katalog REST API** — `http` + `ServiceItem.fromJson/toJson`; UI state Loading/Success/Empty/Error (tombol *Coba Lagi*); pencarian + filter kategori.
3. **Detail layanan** — gambar, nama, kategori, harga, deskripsi, tombol *Tambah ke Keranjang*.
4. **Keranjang (Provider)** — `CartProvider` (`ChangeNotifier`): tambah, +/-, hapus, total otomatis, badge ikon.
5. **Form booking tervalidasi** — `Form` + `GlobalKey<FormState>`: nama, HP/WA (angka & format 08/628), tanggal & jam (validasi jam operasional), metode pembayaran; keyboard menutup otomatis.
6. **Riwayat persisten (SQLite)** — `sqflite`, tersimpan per akun, tetap ada setelah aplikasi ditutup.
7. **Rekayasa perangkat lunak** — struktur `models/ services/ providers/ screens/ widgets/`, Git, `flutter analyze`, APK release.

## Struktur `lib/`
```
lib/
├── main.dart
├── firebase_options.dart        (dibuat ulang oleh flutterfire configure)
├── models/      service_item, cart_item, transaction_record
├── services/    api_service, auth_service, database_helper
├── providers/   cart_provider, transaction_provider
├── screens/     auth_gate, login, register, home, catalog, detail, cart, checkout, success, history, profile
├── widgets/     state_views, service_card, service_image, cart_badge
├── theme/       app_theme
└── utils/       format
```

## Cara Menjalankan
Lihat **`docs/SETUP.md`** (langkah lengkap dari nol sampai APK release).

## Screenshot
_(tambahkan screenshot: login, katalog, detail, keranjang, checkout, riwayat)_
