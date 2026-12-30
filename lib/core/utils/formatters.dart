
/// Small date and money formatters so no extra package is needed.
/// Month and weekday names follow the current app language.
class Formatters {
  Formatters._();

  static const _shortEn = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  static const _namesEn = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  // Levantine month names, as used in Jordan.
  static const _weekdaysEn = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static List<String> get monthNames => _namesEn;
  static List<String> get _short => _shortEn;
  static List<String> get weekdays => _weekdaysEn;

  static String dayMonth(DateTime d) => '${d.day} ${_short[d.month - 1]}';

  static String full(DateTime d) => '${d.day} ${_short[d.month - 1]} ${d.year}';

  static String weekday(DateTime d) => weekdays[d.weekday - 1];

  static String range(DateTime a, DateTime b) {
    final same = a.year == b.year && a.month == b.month && a.day == b.day;
    return same ? dayMonth(a) : '${dayMonth(a)} - ${dayMonth(b)}';
  }

  static String ago(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    }
    if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    }
    return dayMonth(time);
  }

  static String jd(num value) =>
      'JD ${value.round()}';

  static String money(double value) {
    final fixed = value.toStringAsFixed(2);
    final parts = fixed.split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (m) => ',',
    );
    return '$whole.${parts[1]}';
  }
}
