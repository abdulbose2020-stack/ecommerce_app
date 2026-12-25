import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/data/products.dart';
import 'package:ecommerce_app/providers/favorites_provider.dart';
import 'package:ecommerce_app/screens/favorites_page.dart';

void main() {
  testWidgets('shows the empty favorites message', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: FavoritesPage())),
    );

    expect(find.text('❤️ No favorite products yet'), findsOneWidget);
  });

  testWidgets('displays products saved in favorites', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(favoritesProvider.notifier).toggleFavorite(products.first);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: FavoritesPage()),
      ),
    );

    expect(find.text(products.first.title), findsOneWidget);
    expect(find.text('#${products.first.price}'), findsOneWidget);
  });
}
