import 'package:flutter_test/flutter_test.dart';
import 'package:modular_control/cart.dart';

void main() {
  group('Cart', () {
    test('додавання товару збільшує count', () {
      final cart = Cart();
      cart.add('apple', 2);
      expect(cart.count, 2);
    });

    test('додавання того самого id накопичує кількість', () {
      final cart = Cart();
      cart.add('apple', 1);
      cart.add('apple', 3);
      expect(cart.count, 4);
    });

    test('remove видаляє товар', () {
      final cart = Cart();
      cart.add('apple', 2);
      cart.remove('apple');
      expect(cart.count, 0);
    });

    test('add з qty <= 0 кидає ArgumentError', () {
      final cart = Cart();
      expect(() => cart.add('apple', 0), throwsA(isA<ArgumentError>()));
      expect(() => cart.add('apple', -1), throwsA(isA<ArgumentError>()));
    });
  });
}
