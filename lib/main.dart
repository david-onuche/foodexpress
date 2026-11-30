import 'package:flutter/material.dart';
import 'package:foodexpress/auth/welcome_screen.dart';
import 'package:foodexpress/service/cart_service.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Food Express',
        home: WelcomeScreen(),
      ),
    );
  }
}
