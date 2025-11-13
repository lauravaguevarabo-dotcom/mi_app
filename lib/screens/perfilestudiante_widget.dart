import 'package:flutter/material.dart';
import 'inicio_widget.dart';

class PerfilEstudianteWidget extends StatefulWidget {
  const PerfilEstudianteWidget({super.key});

  @override
  State<PerfilEstudianteWidget> createState() => _PerfilEstudianteWidgetState();
}

class _PerfilEstudianteWidgetState extends State<PerfilEstudianteWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/fondo_ecci.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Panel principal
          Center(
            child: Container(
              width: 340,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Encabezado
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/ecci_logo.png',
                          width: 80,
                          height: 50,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.school, size: 45, color: Color(0xFF00457A));
                          },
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

                    // Título principal
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/icono_perfil.png',
                          width: 35,
                          height: 35,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.person, size: 35, color: Color(0xFF00457A));
                          },
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'PERFIL DEL ESTUDIANTE',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Datos principales
                    _info('Nombre del Estudiante:', 'Alberto Benavidez'),
                    _info('Código:', '109922'),
                    _info('Carrera:', 'Ingeniería en Sistemas'),
                    _info('Estado:', 'Activo'),
                    _info('Fecha de nacimiento:', '22/08/2001'),
                    _info('Edad:', '22'),
                    _info('Semestre:', '6'),
                    _info('Promedio acumulado:', '4.5'),

                    const SizedBox(height: 20),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'INFORMACIÓN DE EMERGENCIA',
                        style: TextStyle(
                          color: Color(0xFF00457A),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _info('Nombre del Contacto:', 'Alfreda Benavidez'),
                    _info('Fecha de nacimiento:', '22/08/1955'),
                    _info('Edad:', '54'),
                    _info('Parentesco:', 'Madre'),
                    _info('Número Telefónico:', '311 355 2829'),

                    const SizedBox(height: 25),

                    // Botón volver
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const InicioWidget()),
                        );
                      },
                      icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white),
                      label: const Text('Volver', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00457A),
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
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

  // Widget de información
  Widget _info(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              titulo,
              style: const TextStyle(
                color: Color(0xFF00457A),
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              valor,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
