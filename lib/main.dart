import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:calculadora/pantallas/pantalla_inicio.dart'; // Importa la nueva pantalla de inicio

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Usamos GetMaterialApp para habilitar las funcionalidades de navegación de GetX
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Pro',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter', // Establece una fuente moderna
      ),
      // La pantalla de inicio es ahora PantallaInicio
      home: PantallaInicio(),
    );
  }
}
