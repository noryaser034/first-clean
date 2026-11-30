import 'package:first_clean/features/orders/presentation/order_progress.dart';
import 'package:first_clean/features/orders/presentation/order_step_kind.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  List<OrderStepKind> kinds(OrderProgress progress) => [
    for (var index = 0; index < progress.length; index++) progress.kind(index),
  ];

  const done = OrderStepKind.done;
  const current = OrderStepKind.current;
  const upcoming = OrderStepKind.upcoming;

  test('places english and arabic statuses on the path', () {
    for (final (name, expected) in [
      ('Pending', [current, upcoming, upcoming, upcoming]),
      ('جاري الاستلام', [current, upcoming, upcoming, upcoming]),
      ('InProgress', [done, current, upcoming, upcoming]),
      ('جاري التنفيذ', [done, current, upcoming, upcoming]),
      ('Washing', [done, current, upcoming, upcoming]),
      ('جاهز', [done, done, current, upcoming]),
      ('Delivered', [done, done, done, done]),
    ]) {
      expect(kinds(OrderProgress(name)), expected, reason: name);
    }
  });

  test('keeps every step grey for an unknown status', () {
    final progress = OrderProgress('Lost');
    expect(kinds(progress), everyElement(upcoming));
    expect(progress.label(0), 'قيد الانتظار');
  });

  test('labels the current step with the name the API sent', () {
    final progress = OrderProgress('جاري الاستلام');
    expect(progress.label(0), 'جاري الاستلام');
    expect(progress.label(3), 'تم التسليم');
  });
}
