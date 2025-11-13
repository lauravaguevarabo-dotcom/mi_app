import 'package:flutter/material.dart';
import 'inicio_widget.dart';

class GestionCertificadosWidget extends StatefulWidget {
  const GestionCertificadosWidget({super.key});

  @override
  State<GestionCertificadosWidget> createState() => _GestionCertificadosWidgetState();
}

class _GestionCertificadosWidgetState extends State<GestionCertificadosWidget> {
  final List<Map<String, String>> certificados = [
    {'codigo': '0000021321325451243', 'fecha': '11/06/2023'},
    {'codigo': '0000021321325456543', 'fecha': '10/01/2023'},
    {'codigo': '0000021321325451243', 'fecha': '11/06/2023'},
    {'codigo': '0000021321325456543', 'fecha': '10/01/2023'},
  ];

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
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.school, size: 45, color: Color(0xFF00457A)),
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

                  // Información del estudiante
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

                  // Título
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/icono_admin.png',
                        width: 35,
                        height: 35,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.manage_accounts, size: 35, color: Color(0xFF00457A)),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'GESTIÓN ADMINISTRATIVA',
                        style: TextStyle(
                          color: Color(0xFF00457A),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Lista de certificados
                  Expanded(
                    child: ListView.builder(
                      itemCount: certificados.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                certificados[index]['codigo']!,
                                style: const TextStyle(
                                  color: Color(0xFF00457A),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                certificados[index]['fecha']!,
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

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
        ],
      ),
    );
  }
}
