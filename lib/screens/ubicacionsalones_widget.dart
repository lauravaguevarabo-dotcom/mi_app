import 'package:flutter/material.dart';
import 'inicio_widget.dart'; 

class UbicacionSalonesWidget extends StatefulWidget {
  const UbicacionSalonesWidget({super.key});

  @override
  State<UbicacionSalonesWidget> createState() => _UbicacionSalonesWidgetState();
}

class _UbicacionSalonesWidgetState extends State<UbicacionSalonesWidget> {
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
                color: Colors.white.withOpacity(0.9),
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
                        Image.asset(
                          'assets/images/ubicacion.png', // cambia al ícono que tengas
                          width: 35,
                          height: 35,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'UBICACIÓN DE SALONES',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Lista de materias con ubicación
                    _filaSalon(
                      'BIOLOGÍA MECÁNICA',
                      'CRISANTO LUQUE 203',
                      'Cra 10 # 19 - 45, Cl. 21 # 5-25, Bogotá',
                      'AGL203',
                    ),
                    const SizedBox(height: 15),
                    _filaSalon(
                      'PROGRAMACIÓN III',
                      'CRISANTO LUQUE 903',
                      'Cra 10 # 19 - 45, Cl. 21 # 5-25, Bogotá',
                      'AGL203',
                    ),
                    const SizedBox(height: 15),
                    _filaSalon(
                      'GESTIÓN EMPRESARIAL',
                      'CRISANTO LUQUE 203',
                      'Cra 10 # 19 - 45, Cl. 21 # 5-25, Bogotá',
                      'AGL203',
                    ),
                    const SizedBox(height: 15),
                    _filaSalon(
                      'TELECOMUNICACIONES',
                      'CRISANTO LUQUE 303',
                      'Cra 10 # 19 - 45, Cl. 21 # 5-25, Bogotá',
                      'AGL203',
                    ),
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

  // Widget auxiliar para cada bloque de información
  Widget _filaSalon(String materia, String salon, String direccion, String codigo) {
    return Column(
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
        const SizedBox(height: 4),
        Text(
          salon,
          style: const TextStyle(
            color: Color(0xFF00457A),
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          direccion,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          codigo,
          style: const TextStyle(
            color: Color(0xFF00457A),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Divider(thickness: 0.7, color: Color(0xFF00457A)),
      ],
    );
  }
}
