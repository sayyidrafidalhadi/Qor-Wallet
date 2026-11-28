import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'presentation/screens/home_screen.dart';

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
          GoRoute(path: '/', builder: (_, __) => const QorWalletHome()),
        ],
      ),
    );
  }
}
EOF