import 'package:intl/intl.dart';

final NumberFormat _pkrFormatter = NumberFormat('#,##0.00');

String formatPkr(num amount) => 'PKR ${_pkrFormatter.format(amount)}';
