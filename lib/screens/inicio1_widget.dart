import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:math' as math;

import 'package:mi_app_figma/screens/login_widget.dart';
import 'package:mi_app_figma/screens/register_widget.dart';

class Inicio1Widget extends StatefulWidget {
  const Inicio1Widget({super.key});

  @override
  State<Inicio1Widget> createState() => _Inicio1WidgetState();
}

class _Inicio1WidgetState extends State<Inicio1Widget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🟦 Fondo institucional
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Ecci1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🟩 Panel central estilo ECCI (mismo que las otras pantallas)
          Center(
            child: Container(
              width: 340,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.90),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // LOGO SUPERIOR
                  Image.asset(
                    'assets/images/Image1.png',
                    width: 210,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 20),

                  // Imagen central + vectores
                  SizedBox(
                    width: 260,
                    height: 250,
                    child: Stack(
                      children: [
                        Image.asset(
                          'assets/images/Image4.png',
                          width: 260,
                          fit: BoxFit.contain,
                        ),

                        // 🔹 VECTORES SVG ROTADOS (idénticos a tu diseño)
                        Positioned(
                          top: 55,
                          left: 200,
                          child: Transform.rotate(
                            angle: -31 * math.pi / 180,
                            child: SvgPicture.asset('assets/images/vector1.svg'),
                          ),
                        ),
                        Positioned(
                          top: 50,
                          left: 218,
                          child: Transform.rotate(
                            angle: -77 * math.pi / 180,
                            child: SvgPicture.asset('assets/images/vector2.svg'),
                          ),
                        ),
                        Positioned(
                          top: 51,
                          left: 235,
                          child: Transform.rotate(
                            angle: -120 * math.pi / 180,
                            child: SvgPicture.asset('assets/images/vector3.svg'),
                          ),
                        ),
                        Positioned(
                          top: 65,
                          left: 245,
                          child: Transform.rotate(
                            angle: -165 * math.pi / 180,
                            child: SvgPicture.asset('assets/images/vector4.svg'),
                          ),
                        ),
                        Positioned(
                          top: 82,
                          left: 240,
                          child: Transform.rotate(
                            angle: 148 * math.pi / 180,
                            child: SvgPicture.asset('assets/images/vector5.svg'),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // TEXTO BIENVENIDA
                  const Text(
                    '¡BIENVENIDOS ESTUDIANTES!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF00457A),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // 🔵 Botón Iniciar sesión
                  _botonPrincipal(
                    texto: 'INICIAR SESIÓN',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginWidget(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // 🔵 Botón Registrarse
                  _botonPrincipal(
                    texto: 'REGISTRARSE',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterWidget(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Botones estilo ECCI
  Widget _botonPrincipal({required String texto, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 260,
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          border: Border.all(
            color: const Color(0xFF00457A),
            width: 1.3,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          texto,
          style: const TextStyle(
            color: Color(0xFF00457A),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}








        