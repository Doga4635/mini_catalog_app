import 'package:flutter/material.dart';
import 'package:mini_catalog_app/screens/main_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.inversePrimary,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'images/app_logo.png',
              width: 214, 
              height: 218,
              cacheWidth: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.only(top: 10,bottom: 6),
              child: const Text(
                'QuickCart',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
            const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text(
                        "Let's start making a shopping list!",
                        style: TextStyle(color: Colors.black,fontSize: 16),
                    ),
                  ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainScreen(title: 'Explore')));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                fixedSize: const Size(214, 55),
              ),
              child: Center(child: const Text('Get Started', style: TextStyle(fontSize: 18))),
            ),
          ],
        ),
      ),
    );
  }
}