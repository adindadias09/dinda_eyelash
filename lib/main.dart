import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/cart_provider.dart';
import 'providers/transaction_provider.dart';
import 'screens/auth_gate.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');

  String? firebaseError;
  try {
    final options = DefaultFirebaseOptions.currentPlatform;
    if (options.apiKey.startsWith('GANTI')) {
      firebaseError =
          'Firebase belum dikonfigurasi. Jalankan `flutterfire configure` '
          'di folder proyek, lalu jalankan ulang aplikasi.';
    } else {
      await Firebase.initializeApp(options: options);
    }
  } catch (e) {
    firebaseError = 'Gagal menginisialisasi Firebase: $e';
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
      ],
      child: DindaEyelashApp(firebaseError: firebaseError),
    ),
  );
}

class DindaEyelashApp extends StatelessWidget {
  final String? firebaseError;
  const DindaEyelashApp({super.key, this.firebaseError});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dinda Eyelash',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: firebaseError == null
          ? const AuthGate()
          : Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(firebaseError!, textAlign: TextAlign.center),
                ),
              ),
            ),
    );
  }
}
