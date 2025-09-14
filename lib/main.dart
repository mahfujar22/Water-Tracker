import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'home_screen.dart';

void main() {
  runApp(const WaterConsume());
}

class WaterConsume extends StatelessWidget {
  const WaterConsume({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
