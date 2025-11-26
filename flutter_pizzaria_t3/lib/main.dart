import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'view/auth_page.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(MaterialApp(
    home: AuthPage(), 
    debugShowCheckedModeBanner: false,
    title: "Pizzarias Premiadas",
    theme: ThemeData(
      primaryColor: const Color(0xFFCD212A),
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: const Color(0xFFCD212A),
        secondary: const Color(0xFF008C45),
      ),
      scaffoldBackgroundColor: const Color(0xFFF4F8F1),
    ),
  ));
}