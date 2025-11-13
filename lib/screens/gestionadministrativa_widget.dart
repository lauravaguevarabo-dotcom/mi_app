import 'package:flutter/material.dart';
import 'inicio_widget.dart';
import 'gestionpagos_widget.dart';
import 'gestioncertificados_widget.dart';

class GestionAdministrativaWidget extends StatefulWidget {
  const GestionAdministrativaWidget({super.key});

  @override
  State<GestionAdministrativaWidget> createState() => _GestionAdministrativaWidgetState();
}

class _GestionAdministrativaWidgetState extends State<GestionAdministrativaWidget> {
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
                  // Encabezado superior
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

                  // Título principal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/icono_admin.png',
                        width: 35,
                        height: 35,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.manage_accounts, size: 35, color: Color(0xFF00457A));
                        },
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
                  const SizedBox(height: 25),

                  // 🔹 Botones mejorados
                  _opcionItem(
                    titulo: 'Pagos',
                    iconoRuta: 'assets/images/icono_pago.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GestionPagosWidget()),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  _opcionItem(
                    titulo: 'Certificados',
                    iconoRuta: 'assets/images/icono_certificado.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GestionCertificadosWidget()),
                      );
                    },
                  ),

                  const Spacer(),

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

  // 🔹 Estilo actualizado para las opciones
  Widget _opcionItem({
    required String titulo,
    required String iconoRuta,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      splashColor: Colors.blue.withOpacity(0.1),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(
              iconoRuta,
              width: 35,
              height: 35,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.insert_drive_file, size: 35, color: Color(0xFF00457A));
              },
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                titulo,
                style: const TextStyle(
                  color: Color(0xFF00457A),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF00457A), size: 20),
          ],
        ),
      ),
    );
  }
}

