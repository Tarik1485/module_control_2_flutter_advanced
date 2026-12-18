import 'package:flutter_test/flutter_test.dart';
import 'package:module_control_2_flutter_advanced/cart.dart';

void main() {
  group('Cart tests', () {
    test('додає один товар', () {
      final cart = Cart();

      cart.add('apple');

      expect(cart.count, 1);
    });

    test('додає кілька одиниць товару', () {
      final cart = Cart();

      cart.add('apple', 3);
      cart.add('banana', 2);

      expect(cart.count, 5);
    });

    test('видаляє товар', () {
      final cart = Cart();

      cart.add('apple', 2);
      cart.remove('apple');

      expect(cart.count, 0);
    });

    test('викидає ArgumentError для кількості менше або рівної нулю', () {
      final cart = Cart();

      expect(() => cart.add('apple', 0), throwsArgumentError);
      expect(() => cart.add('apple', -1), throwsArgumentError);
    });
  });
}
