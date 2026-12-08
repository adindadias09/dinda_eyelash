# Panduan Setup (dari nol sampai APK)

Folder ini hanya berisi `lib/`, `assets/`, `api_data/`, `pubspec.yaml`. Folder `android/` dibuat oleh Flutter.

## 1. Buat proyek Flutter & salin file
```bash
flutter create --org id.ac.uinjambi.si5c --project-name dinda_eyelash dinda_eyelash
```
Salin (timpa) ke dalam folder `dinda_eyelash` hasil perintah itu: `lib/`, `assets/`, `api_data/`, `docs/`, `README.md`, `pubspec.yaml`, `analysis_options.yaml`.
Package Android otomatis menjadi `id.ac.uinjambi.si5c.dinda_eyelash`.

```bash
cd dinda_eyelash
flutter pub get
```
(`pubspec.yaml` memakai `any` agar versi mengikuti Flutter Anda. Jika ingin versi terkunci: `flutter pub upgrade --major-versions`.)

## 2. REST API (GitHub raw)
1. Buat repositori **public** di GitHub bernama `dinda_eyelash`, push seluruh proyek (termasuk `api_data/services.json`).
2. Buka `lib/services/api_service.dart`, ganti `USERNAME_GITHUB` pada `servicesUrl` dengan username GitHub Anda.
3. Cek di browser: URL tersebut harus menampilkan JSON.

## 3. Firebase Authentication
1. https://console.firebase.google.com → buat project → **Authentication → Sign-in method → Email/Password → Enable**.
2. Di terminal proyek:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
Pilih project, centang **android**. Perintah ini menimpa `lib/firebase_options.dart` dan memasang `google-services.json`.
3. Jika build gagal karena minSdk, set `minSdk = 23` di `android/app/build.gradle(.kts)`.

## 4. Izin Android (WAJIB agar APK release bisa online)
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```
(letakkan di atas tag `<application>`), dan tambahkan di dalam `<manifest>` agar tombol WhatsApp berfungsi di Android 11+:
```xml
<queries>
  <intent><action android:name="android.intent.action.VIEW"/><data android:scheme="https"/></intent>
</queries>
```
Ubah nama aplikasi: pada `<application ... android:label="Dinda Eyelash">`.

## 5. Ikon peluncur
```bash
dart run flutter_launcher_icons
```

## 6. Jalankan, analisis, build
```bash
flutter run
flutter analyze
flutter build apk --release
```
APK: `build/app/outputs/flutter-apk/app-release.apk`. Upload ke Google Drive (Anyone with the link).

## 7. Git (minimal 5 commit bermakna)
Contoh urutan: `init project & tema` → `auth firebase` → `katalog REST API` → `keranjang provider` → `checkout & riwayat sqflite` → `ikon, nama app, build rilis`.
