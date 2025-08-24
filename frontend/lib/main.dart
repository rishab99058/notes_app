import 'package:flutter/material.dart';
import 'package:frontend/features/auth/pages/login.dart';
import 'package:frontend/features/auth/pages/signUp.dart';
import 'package:frontend/theme/inputDecoirationTheme.dart';
import 'package:frontend/theme/selevatedButtonStyle.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
         elevatedButtonTheme: ElevatedButtonThemeData(
          style: elevatedButtonTheme,  // Apply your custom ElevatedButton style globally
        )
       
      ),
      home:const LoginWidget(),
    );
  }
}

