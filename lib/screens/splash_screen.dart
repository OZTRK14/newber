import 'package:flutter/material.dart';
import 'package:newberapp/screens/main_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // --- DEĞİŞTİRİLEN KISIM ---
            Image.asset('assets/images/logo.png', width: 150),
            // --- DEĞİŞİKLİK BİTTİ ---
            const SizedBox(height: 24.0),

            const SizedBox(height: 8.0),
            const Text(
              'Dünyadan newber?',
              style: TextStyle(fontSize: 18.0, color: Colors.grey),
            ),
            const SizedBox(height: 48.0),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const MainScreen()),
                );
              },
              child: const Text('GİRİŞ'),
            ),
          ],
        ),
      ),
    );
  }
}
