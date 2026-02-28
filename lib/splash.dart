import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 64, 191, 255),

      body: Center(
        child: Image.asset(
          'assets/png/logo.png',
          width: 72,
          height: 72,
        ),
      ),


    );
  }
}
