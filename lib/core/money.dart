/// Money is stored as whole Egyptian pounds (int) to keep arithmetic exact.
String formatEgp(int value, {bool en = false}) {
  final s = value.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return en ? 'EGP ${b.toString()}' : '${b.toString()} ج.م';
}

String formatNumber(int value) {
  final s = value.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return b.toString();
}

const _arMonths = [
  'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
  'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
];
const _enMonths = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
];

/// Western digits with localised month names: 12 ديسمبر 2026 / 12 Dec 2026
String formatDate(DateTime d, {bool en = false}) {
  final m = en ? _enMonths[d.month - 1] : _arMonths[d.month - 1];
  return '${d.day} $m ${d.year}';
}

/// Phone numbers read left-to-right inside Arabic text.
String ltr(String value) => '\u200E$value';

String formatTime(DateTime d) {
  final h = d.hour.toString().padLeft(2, '0');
  final m = d.minute.toString().padLeft(2, '0');
  return '$h:$m';
}
