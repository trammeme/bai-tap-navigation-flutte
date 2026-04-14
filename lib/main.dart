import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'detail_screen.dart';

void main() {
  runApp(const MyShoppingApp());
}

class MyShoppingApp extends StatelessWidget {
  const MyShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navigation Lab',
      // KHAI BÁO CÁC ĐƯỜNG DẪN (Named Routes)
      initialRoute: '/',
      routes: {
        '/': (context) =>  HomeScreen(),
        '/detail': (context) => const DetailScreen(),
      },
    );
  }
}