import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/data/products.dart';
import 'package:ecommerce_app/providers/favorites_provider.dart';

void main() {
  late ProviderContainer container;
  late FavoritesNotifier favorites;

  setUp(() {
    container = ProviderContainer();
    favorites = container.read(favoritesProvider.notifier);
  });

  tearDown(() {
    container.dispose();
  });

  test('starts with no favorite products', () {
    expect(container.read(favoritesProvider), isEmpty);
  });

  test('adds a product to favorites', () {
    final product = products.first;

    favorites.toggleFavorite(product);

    expect(container.read(favoritesProvider), [product]);
    expect(favorites.isFavorite(product.id), isTrue);
  });

  test('toggling an existing favorite removes it', () {
    final product = products.first;
    favorites
      ..toggleFavorite(product)
      ..toggleFavorite(product);

    expect(container.read(favoritesProvider), isEmpty);
    expect(favorites.isFavorite(product.id), isFalse);
  });

  test('toggling one product leaves other favorites unchanged', () {
    final first = products[0];
    final second = products[1];
    favorites
      ..toggleFavorite(first)
      ..toggleFavorite(second)
      ..toggleFavorite(first);

    expect(container.read(favoritesProvider), [second]);
  });
}
