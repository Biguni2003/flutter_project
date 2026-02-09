import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    ChangeNotifierProvider<CartProvider>(
      create: (_) => CartProvider(),
      child: const FoodoraApp(),
    ),
  );
}

class FoodoraApp extends StatefulWidget {
  const FoodoraApp({super.key});

  static _FoodoraAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_FoodoraAppState>()!;

  @override
  State<FoodoraApp> createState() => _FoodoraAppState();
}

class _FoodoraAppState extends State<FoodoraApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode =
      _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const SplashScreen(),

    );
  }
}
