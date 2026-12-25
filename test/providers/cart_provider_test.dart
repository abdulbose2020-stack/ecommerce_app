import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';

Product makeProduct({
  int id = 1,
  double price = 100,
}) {
  return Product(
    id: id,
    title: 'Test product $id',
    description: 'A product used in cart tests.',
    price: price,
    image: 'assets/images/test.png',
    category: 'Electronics',
  );
}

void main() {
  late ProviderContainer container;
  late CartNotifier cart;

  setUp(() {
    container = ProviderContainer();
    cart = container.read(cartProvider.notifier);
  });

  tearDown(() {
    container.dispose();
  });

  test('starts with an empty cart', () {
    expect(container.read(cartProvider), isEmpty);
  });

  test('adds a product with quantity one', () {
    final product = makeProduct();

    cart.addItem(product);

    expect(container.read(cartProvider), hasLength(1));
    expect(container.read(cartProvider).single.product.id, product.id);
    expect(container.read(cartProvider).single.quantity, 1);
  });

  test('adding an existing product increases its quantity', () {
    final product = makeProduct();
    cart.addItem(product);

    cart.addItem(product);

    expect(container.read(cartProvider), hasLength(1));
    expect(container.read(cartProvider).single.quantity, 2);
  });

  test('increases and decreases quantity without going below one', () {
    final product = makeProduct();
    cart.addItem(product);

    cart.increaseQuantity(product.id);
    cart.decreaseQuantity(product.id);

    expect(container.read(cartProvider).single.quantity, 1);

    cart.decreaseQuantity(product.id);

    expect(container.read(cartProvider).single.quantity, 1);
  });

  test('removes only the selected product', () {
    cart
      ..addItem(makeProduct(id: 1))
      ..addItem(makeProduct(id: 2));

    cart.removeItem(1);

    expect(container.read(cartProvider), hasLength(1));
    expect(container.read(cartProvider).single.product.id, 2);
  });

  test('clears every item', () {
    cart
      ..addItem(makeProduct(id: 1))
      ..addItem(makeProduct(id: 2));

    cart.clearCart();

    expect(container.read(cartProvider), isEmpty);
  });

  test('calculates item count and total price from cart contents', () {
    cart
      ..addItem(makeProduct(id: 1, price: 100))
      ..addItem(makeProduct(id: 2, price: 50))
      ..increaseQuantity(1);

    expect(container.read(cartItemCountProvider), 3);
    expect(container.read(cartTotalPriceProvider), 250);
  });
}
