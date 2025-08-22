import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:newberapp/http_overrides.dart';
import 'package:newberapp/providers/favorites_provider.dart'; // Bu import'un olduğundan emin olun
import 'package:newberapp/providers/news_provider.dart';
import 'package:newberapp/screens/splash_screen.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  HttpOverrides.global = MyHttpOverrides();
  await dotenv.load(fileName: "assets/.env");

  runApp(
    // Uygulamamıza birden fazla "yönetici" (Provider) tanıtıyoruz.
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => NewsProvider()),
        // FavoritesProvider'ı burada oluşturup uygulamaya tanıtıyoruz.
        ChangeNotifierProvider(create: (context) => FavoritesProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
