import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/data/products.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/cart_page.dart';

void main() {
  testWidgets('shows the empty-cart message when no products are present', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: CartPage()),
      ),
    );

    expect(find.text('🛒 Your cart is empty'), findsOneWidget);
    expect(find.text('Proceed to Checkout'), findsNothing);
  });

  testWidgets('updates quantity and total when cart controls are used', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(cartProvider.notifier).addItem(products.first);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: CartPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(products.first.title), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('#${products.first.price.toStringAsFixed(2)}'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_circle));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(
      find.text('#${(products.first.price * 2).toStringAsFixed(2)}'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.remove_circle));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('#${products.first.price.toStringAsFixed(2)}'), findsOneWidget);
  });

  testWidgets('removing the final product returns to the empty-cart state', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(cartProvider.notifier).addItem(products.first);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: CartPage()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    expect(find.text('🛒 Your cart is empty'), findsOneWidget);
    expect(find.text('Proceed to Checkout'), findsNothing);
  });
}
