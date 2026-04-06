import 'package:flutter/material.dart';
import 'package:deber5/screens/home_screen.dart'; // Importa el archivo de la carpeta screens

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Clima',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(), // Aquí llamas a la pantalla principal
    );
  }
}
