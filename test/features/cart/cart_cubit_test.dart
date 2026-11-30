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

  test('updates and removes quantities', () {
    cart
      ..add(_line(0, 25, 2))
      ..updateQuantity(0, 5)
      ..updateQuantity(7, 5);
    expect(cart.state.pieces, 5);
    cart.updateQuantity(0, 0);
    expect(cart.state.isEmpty, isTrue);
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
