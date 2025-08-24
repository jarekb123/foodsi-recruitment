import 'package:flutter/material.dart';
import 'package:foodsi_recruitment/features/marketplace/marketplace_page.dart';
import 'package:foodsi_recruitment/features/product_details/product_details_page.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => MarketplacePage()),
    GoRoute(
      path: '/product/:id',
      builder:
          (_, state) => ProductDetailsPage(id: state.pathParameters['id']!),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
