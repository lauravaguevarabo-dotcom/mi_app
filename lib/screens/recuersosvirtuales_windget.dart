import 'package:flutter/material.dart';
import 'inicio_widget.dart';

class RecursosVirtualesWidget extends StatefulWidget {
  const RecursosVirtualesWidget({super.key});

  @override
  State<RecursosVirtualesWidget> createState() => _RecursosVirtualesWidgetState();
}

class _RecursosVirtualesWidgetState extends State<RecursosVirtualesWidget> {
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
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Encabezado con logo e iconos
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
                          'assets/images/icono_recursos.png',
                          width: 35,
                          height: 35,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.menu_book, size: 35, color: Color(0xFF00457A));
                          },
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'RECURSOS VIRTUALES',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Grid de recursos
                    GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _tarjetaRecurso(),
                        _tarjetaRecurso(),
                        _tarjetaRecurso(),
                      ],
                    ),

                    const SizedBox(height: 30),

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

  // Widget para cada tarjeta de recurso
  Widget _tarjetaRecurso() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/icono_libro.png',
            width: 60,
            height: 60,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.menu_book_outlined, size: 60, color: Color(0xFF00457A));
            },
          ),
          const SizedBox(height: 8),
          const Text(
            'LIBRO',
            style: TextStyle(
              color: Color(0xFF00457A),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            '100 Años De Soledad',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black87,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Text(
            'Biología Mecánica',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF00457A),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Mauricio Torres',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black87,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
