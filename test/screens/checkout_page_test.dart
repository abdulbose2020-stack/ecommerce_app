import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/data/products.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/checkout_page.dart';

void main() {
  Future<ProviderContainer> pumpCheckout(WidgetTester tester) async {
    final container = ProviderContainer();
    container.read(cartProvider.notifier).addItem(products.first);

    await tester.view.setPhysicalSize(const Size(1000, 1600));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: CheckoutPage()),
      ),
    );
    return container;
  }

  testWidgets('shows validation feedback when required fields are empty', (tester) async {
    await pumpCheckout(tester);

    await tester.tap(find.text('Place Order'));
    await tester.pump();

    expect(find.text('Please fill in all fields'), findsOneWidget);
  });

  testWidgets('does not accept whitespace-only required fields', (tester) async {
    await pumpCheckout(tester);

    await tester.enterText(find.widgetWithText(TextField, 'Full Name'), '   ');
    await tester.enterText(find.widgetWithText(TextField, 'Phone Number'), '08012345678');
    await tester.enterText(find.widgetWithText(TextField, 'Delivery Address'), 'Bauchi');
    await tester.tap(find.text('Place Order'));
    await tester.pump();

    expect(find.text('Please fill in all fields'), findsOneWidget);
  });

  testWidgets('clears the cart and confirms a valid demo order', (tester) async {
    final container = await pumpCheckout(tester);

    await tester.enterText(find.widgetWithText(TextField, 'Full Name'), 'Test Customer');
    await tester.enterText(find.widgetWithText(TextField, 'Phone Number'), '08012345678');
    await tester.enterText(find.widgetWithText(TextField, 'Delivery Address'), 'Test address');
    await tester.tap(find.text('Place Order'));
    await tester.pumpAndSettle();

    expect(find.text('Order Successful'), findsOneWidget);
    expect(container.read(cartProvider), isEmpty);
  });
}
