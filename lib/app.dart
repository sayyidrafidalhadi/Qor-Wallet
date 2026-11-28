import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QorWalletApp extends StatelessWidget {
  const QorWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'QorWallet',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo, brightness: Brightness.dark),
      routerConfig: GoRouter(
        routes: [
          GoRoute(path: '/', builder: (_, __) => const Scaffold(body: Center(child: Text('QorWallet')))),
        ],
      ),
    );
  }
}
