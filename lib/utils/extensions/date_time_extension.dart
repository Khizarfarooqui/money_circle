extension DateTimeExt on DateTime {
  bool get isToday {
    return DateTime.now().day == day && DateTime.now().month == month && DateTime.now().year == year;
  }
}