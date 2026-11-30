abstract final class DaysFormatter {
  static String format(int days) => switch (days) {
    1 => 'يوم واحد',
    2 => 'يومين',
    _ => '$days أيام',
  };
}
