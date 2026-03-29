import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/store_service.dart';
import 'services/order_service.dart';
import 'ui/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StoreService()),
        ChangeNotifierProvider(create: (_) => OrderService()),
      ],
      child: const ShopMasterApp(),
    ),
  );
}

class ShopMasterApp extends StatelessWidget {
  const ShopMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopMaster',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}
