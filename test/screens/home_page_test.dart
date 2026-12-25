import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/screens/home_page.dart';

void main() {
  testWidgets('filters products by search text', (tester) async {
    await tester.view.setPhysicalSize(const Size(1000, 1600));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HomePage())),
    );

    expect(find.text('Google Pixel 11 Pro'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Google Pixel');
    await tester.pumpAndSettle();

    expect(find.text('Google Pixel 11 Pro'), findsOneWidget);
    expect(find.text('iPhone 17 Pro Max'), findsNothing);
  });

  testWidgets('filters products by category and clears the filter when tapped again', (tester) async {
    await tester.view.setPhysicalSize(const Size(1000, 1600));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HomePage())),
    );

    await tester.tap(find.text('Shoes'));
    await tester.pumpAndSettle();

    expect(find.text('Sport Sneakers'), findsOneWidget);
    expect(find.text('iPhone 17 Pro Max'), findsNothing);

    await tester.tap(find.text('Shoes'));
    await tester.pumpAndSettle();

    expect(find.text('iPhone 17 Pro Max'), findsOneWidget);
  });
}
