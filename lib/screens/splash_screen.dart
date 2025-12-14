import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Espera 3 segundos y navega a la pantalla de bienvenida
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/welcome');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 11, 153, 101),
              Color.fromARGB(255, 11, 153, 101),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // LOGO (círculo con ícono)
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Text(
                'Ψq',
                style: TextStyle(
                  fontSize: 40,
                  color: Color.fromARGB(255, 11, 153, 101),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),
            // Nombre de la app
            Text(
              'SmartMenu',
              style: TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            // Subtítulo
            Text(
              'Tu asistente de menús inteligente',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            SizedBox(height: 30),
            // Puntos de carga
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, size: 10, color: Colors.white),
                SizedBox(width: 5),
                Icon(Icons.circle, size: 10, color: Colors.white70),
                SizedBox(width: 5),
                Icon(Icons.circle, size: 10, color: Colors.white38),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
