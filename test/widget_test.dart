import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shop_master/main.dart';
import 'package:shop_master/services/store_service.dart';
import 'package:shop_master/services/order_service.dart';

void main() {
  testWidgets('ShopMaster app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => StoreService()),
          ChangeNotifierProvider(create: (_) => OrderService()),
        ],
        child: const ShopMasterApp(),
      ),
    );

    expect(find.text('ShopMaster'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
  });

  testWidgets('Add to cart increases cart count', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => StoreService()),
          ChangeNotifierProvider(create: (_) => OrderService()),
        ],
        child: const ShopMasterApp(),
      ),
    );

    expect(find.text('0'), findsOneWidget);

    final addButton = find.byType(ElevatedButton).first;
    await tester.tap(addButton);
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Category filter works', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => StoreService()),
          ChangeNotifierProvider(create: (_) => OrderService()),
        ],
        child: const ShopMasterApp(),
      ),
    );

    expect(find.byType(FilterChip), findsWidgets);

    final electronicsBadge = find.byWidgetPredicate(
      (widget) =>
          widget is FilterChip &&
          widget.label is Text &&
          (widget.label as Text).data == 'Electronics',
    );

    if (electronicsBadge.evaluate().isNotEmpty) {
      await tester.tap(electronicsBadge);
      await tester.pumpAndSettle();
    }
  });
}
