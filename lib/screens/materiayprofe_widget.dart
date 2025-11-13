import 'package:flutter/material.dart';
import 'inicio_widget.dart'; // Importa tu pantalla principal

class MateriasProfesoresWidget extends StatefulWidget {
  const MateriasProfesoresWidget({super.key});

  @override
  State<MateriasProfesoresWidget> createState() => _MateriasProfesoresWidgetState();
}

class _MateriasProfesoresWidgetState extends State<MateriasProfesoresWidget> {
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

          // Panel central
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
                        'assets/images/profesor.png', // puedes cambiar el ícono según tu recurso
                        width: 35,
                        height: 35,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'MATERIAS Y PROFESORES',
                        style: TextStyle(
                          color: Color(0xFF00457A),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Lista de materias y profesores
                  _filaMateria('BIOLOGÍA MECÁNICA', 'MAURICIO TORRES'),
                  const SizedBox(height: 10),
                  _filaMateria('PROGRAMACIÓN III', 'LUCIA GÓMEZ'),
                  const SizedBox(height: 10),
                  _filaMateria('GESTIÓN EMPRESARIAL', 'MAURICIO TORRES'),
                  const SizedBox(height: 10),
                  _filaMateria('TELECOMUNICACIONES', 'LUCIA GÓMEZ'),
                  const SizedBox(height: 30),

                  // Botón para volver al inicio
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
        ],
      ),
    );
  }

  // Widget auxiliar para mostrar materia y profesor en una fila
  Widget _filaMateria(String materia, String profesor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          profesor,
          style: const TextStyle(
            color: Color(0xFF00457A),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
