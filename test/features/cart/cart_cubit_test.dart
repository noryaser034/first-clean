import 'package:first_clean/features/cart/domain/entities/cart_line.dart';
import 'package:first_clean/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

CartLine _line(int id, double price, int quantity) => CartLine(
  itemServiceID: id,
  itemName: 'قميص',
  serviceName: 'كوي فقط',
  price: price,
  durationDays: 1,
  quantity: quantity,
);

CartLine _dynamic(int id, int quantity) => CartLine(
  itemServiceID: id,
  itemName: 'سجاد',
  serviceName: 'تنظيف',
  price: 0,
  durationDays: 3,
  quantity: quantity,
  isDynamicPrice: true,
);

void main() {
  late CartCubit cart;

  setUp(() => cart = CartCubit());
  tearDown(() => cart.close());

  test('adds lines and estimates the total', () {
    cart
      ..add(_line(0, 25, 2))
      ..add(_line(1, 15, 1));
    expect(cart.state.lines, hasLength(2));
    expect(cart.state.pieces, 3);
    expect(cart.state.estimateTotal, 65);
  });

  test('merges the same service and keeps the newest price', () {
    cart
      ..add(_line(0, 25, 2))
      ..add(_line(0, 30, 1));
    expect(cart.state.lines.single, _line(0, 30, 3));
  });

  test('the estimate counts fixed lines only and flags dynamic ones', () {
    cart
      ..add(_line(0, 25, 2))
      ..add(_dynamic(7, 3));
    expect(cart.state.estimateTotal, 50);
    expect(cart.state.pieces, 5);
    expect(cart.state.hasDynamicPrice, isTrue);
    cart.remove(7);
    expect(cart.state.hasDynamicPrice, isFalse);
  });

  test('a dynamic line stays out of the total even with a listed price', () {
    cart.add(_dynamic(7, 2).copyWith(price: 40));
    expect(cart.state.lines.single.total, 0);
    expect(cart.state.estimateTotal, 0);
  });

  test('removes one line and clears all', () {
    cart
      ..add(_line(0, 25, 2))
      ..add(_line(1, 15, 1))
      ..remove(0);
    expect(cart.state.lines.single.itemServiceID, 1);
    cart.clear();
    expect(cart.state.isEmpty, isTrue);
  });
}
