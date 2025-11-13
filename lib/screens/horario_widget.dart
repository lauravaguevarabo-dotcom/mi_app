import 'package:flutter/material.dart';
import 'inicio_widget.dart';

class HorarioWidget extends StatefulWidget {
  const HorarioWidget({super.key});

  @override
  State<HorarioWidget> createState() => _HorarioWidgetState();
}

class _HorarioWidgetState extends State<HorarioWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo ECCI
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

          // Panel central
          Center(
            child: Container(
              width: 340,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                            Icon(Icons.email_outlined,
                                color: Color(0xFF00457A)),
                            SizedBox(width: 10),
                            Icon(Icons.notifications_none_outlined,
                                color: Color(0xFF00457A)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Datos del estudiante
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Nombre del Estudiante: Alberto Benavidez\nEstado: Activo',
                        style: TextStyle(
                          color: Color(0xFF00457A),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Título principal
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.schedule_outlined,
                            color: Color(0xFF00457A), size: 28),
                        const SizedBox(width: 8),
                        const Text(
                          'HORARIO',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Sección de hoy
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'HOY VIERNES 22 ABRIL',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _cardMateria(
                      'assets/images/bio.png',
                      'BIOLOGÍA MECÁNICA',
                      'AGL203',
                      'Crisanto Luque 203',
                      'Mauricio Torres',
                    ),
                    const SizedBox(height: 10),
                    _cardMateria(
                      'assets/images/prog.png',
                      'PROGRAMACIÓN III',
                      'AGL303',
                      'Crisanto Luque 903',
                      'Lucía Gómez',
                    ),

                    const SizedBox(height: 25),

                    // Sección de mañana
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'MAÑANA SÁBADO 23 ABRIL',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _cardMateria(
                      'assets/images/gestion.png',
                      'GESTIÓN EMPRESARIAL',
                      'AGL203',
                      'Crisanto Luque 303',
                      'Mauricio Torres',
                    ),
                    const SizedBox(height: 10),
                    _cardMateria(
                      'assets/images/telecom.png',
                      'TELECOMUNICACIONES',
                      'AGL203',
                      'Crisanto Luque 903',
                      'Lucía Gómez',
                    ),

                    const SizedBox(height: 30),

                    // Botón pequeño de volver
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const InicioWidget()),
                          );
                        },
                        icon: const Icon(Icons.arrow_back,
                            color: Color(0xFF00457A), size: 18),
                        label: const Text(
                          'Volver',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(
                              color: Color(0xFF00457A), width: 1.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 2,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 8),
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

  // Widget para las tarjetas de materias
  Widget _cardMateria(String imgPath, String materia, String codigo,
      String salon, String profesor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF00457A), width: 1.2),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imgPath),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  materia,
                  style: const TextStyle(
                    color: Color(0xFF00457A),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  codigo,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                  ),
                ),
                Text(
                  salon,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                  ),
                ),
                Text(
                  profesor,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
