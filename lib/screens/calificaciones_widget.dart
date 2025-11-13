import 'package:flutter/material.dart';
import 'inicio_widget.dart'; 

class CalificacionesWidget extends StatefulWidget {
  const CalificacionesWidget({super.key});

  @override
  State<CalificacionesWidget> createState() => _CalificacionesWidgetState();
}

class _CalificacionesWidgetState extends State<CalificacionesWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo institucional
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

          // Panel principal
          Center(
            child: Container(
              width: 340,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Encabezado con logo e iconos
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/Image1.png',
                          width: 80,
                          height: 50,
                          fit: BoxFit.contain,
                        ),
                        Row(
                          children: const [
                            Icon(Icons.email_outlined, color: Color(0xFF00457A)),
                            SizedBox(width: 10),
                            Icon(Icons.notifications_none_outlined, color: Color(0xFF00457A)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Datos del estudiante
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nombre del Estudiante: Alberto Benavidez',
                            style: TextStyle(
                              color: Color(0xFF00457A),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            'Estado: Activo',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Título principal
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/calificaciones.png', // Ícono de notas
                          width: 35,
                          height: 35,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'CALIFICACIONES',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Botones de materias
                    _botonMateria('BIOLOGÍA MECÁNICA'),
                    const SizedBox(height: 15),
                    _botonMateria('PROGRAMACIÓN III'),
                    const SizedBox(height: 15),
                    _botonMateria('GESTIÓN EMPRESARIAL'),
                    const SizedBox(height: 15),
                    _botonMateria('TELECOMUNICACIONES'),
                    const SizedBox(height: 30),

                    // Botón volver
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const InicioWidget()),
                          );
                        },
                        icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white),
                        label: const Text(
                          'Volver',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00457A),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget para cada materia (botón gris con ícono)
  Widget _botonMateria(String materia) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          Image.asset(
            'assets/images/icono_calificacion.png', // ícono de hoja con clip
            width: 30,
            height: 30,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              materia,
              style: const TextStyle(
                color: Color(0xFF00457A),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
