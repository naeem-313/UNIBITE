import 'package:intl/intl.dart';

final _rm = NumberFormat.currency(
  locale: 'ms_MY',
  symbol: 'RM ',
  decimalDigits: 2,
);

String formatRm(double value) => _rm.format(value);

String formatDistance(int meters) {
  if (meters >= 1000) {
    final km = meters / 1000;
    if (km == km.toInt()) {
      return '${km.toInt()}KM';
    }
    return '${km.toStringAsFixed(1)}KM';
  }
  return '${meters}M';
}
