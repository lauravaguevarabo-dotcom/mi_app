import 'package:flutter/material.dart';
import 'screens/inicio1_widget.dart'; 
void main() {
  runApp(const MyApp()); // usa const para optimización
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // agrega super.key para mejores prácticas

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // quita la cinta roja de debug
      title: 'Mi App', // agrega un título opcional
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Inicio1Widget(), 
    );
  }
}



