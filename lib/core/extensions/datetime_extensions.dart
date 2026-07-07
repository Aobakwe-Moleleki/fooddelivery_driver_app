import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String toFriendlyTime() => DateFormat('h:mm a').format(this);

  String toFriendlyDate() => DateFormat('MMM d, y').format(this);

  String toFriendlyDateTime() => DateFormat('MMM d, y • h:mm a').format(this);

  /// "2m ago", "3h ago", "Yesterday", or a full date once it's old enough
  /// that "X days ago" stops being useful at a glance.
  String toRelativeTime() {
    final diff = DateTime.now().difference(this);

    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return toFriendlyDate();
  }
}
