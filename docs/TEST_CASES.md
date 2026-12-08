# Tabel Test Case Black-Box (template — isi kolom Hasil & Status setelah Anda uji sendiri)

| No | Skenario | Langkah | Hasil yang Diharapkan | Hasil Aktual | Status |
|----|----------|---------|-----------------------|--------------|--------|
| 1 | Registrasi akun baru | Isi nama, email valid, sandi ≥6, konfirmasi sama → Daftar | Akun terbuat, langsung masuk Beranda | | |
| 2 | Login salah | Email benar, sandi salah → Masuk | Muncul pesan "Email atau kata sandi salah." | | |
| 3 | Katalog tampil (Success) | Login, buka tab Layanan dengan internet aktif | 10 layanan tampil dengan gambar & harga | | |
| 4 | Error + Coba Lagi | Matikan internet, buka ulang tab Layanan → nyalakan internet → Coba Lagi | Muncul pesan error + tombol Coba Lagi; setelah ditekan data tampil | | |
| 5 | Pencarian/filter | Ketik "wispy"; pilih chip "Perawatan Lainnya" | Daftar tersaring; jika tak ada hasil muncul pesan kosong | | |
| 6 | Keranjang | Tambah Classic 2×, Wispy 1×; ubah qty; hapus satu | Total & badge ikut berubah benar | | |
| 7 | Validasi checkout | Kosongkan nama / HP "0812abc" / jam 23.00 hari Senin | Muncul pesan error tiap field; data tidak tersimpan | | |
| 8 | Checkout sukses | Isi semua data valid → Konfirmasi Booking | Layar sukses + kode transaksi; keranjang kosong | | |
| 9 | Riwayat persisten | Tutup aplikasi sepenuhnya, buka lagi → tab Riwayat | Transaksi tetap ada | | |
| 10 | Logout & sesi | Logout; tutup & buka app | Kembali ke Login; setelah login ulang riwayat akun sama tampil | | |

Bukti screenshot yang diminta laporan: loading, success, error, checkout, riwayat, dan `flutter analyze`.
