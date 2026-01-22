import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:calculadora/pantallas/pantalla_calculadora.dart'; // Importa la calculadora

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey, // Fondo oscuro
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botón de Inicio de Calculadora
            ElevatedButton.icon(
              icon: const Icon(Icons.calculate, size: 50),
              label: const Text(
                'Calculadora',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 10,
              ),
              onPressed: () {
                // Navega a la pantalla de la calculadora
                Get.to(() => PantallaCalculadora());
              },
            ),
          ],
        ),
      ),
    );
  }
}
