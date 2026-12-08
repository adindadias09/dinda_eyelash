import 'package:intl/intl.dart';

String rupiah(int value) =>
    NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0)
        .format(value);

String tanggalJam(DateTime d) =>
    DateFormat('d MMM yyyy, HH:mm', 'id_ID').format(d);

String tanggalLengkap(DateTime d) =>
    DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(d);
