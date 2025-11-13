import 'package:flutter/material.dart';
import 'inicio_widget.dart'; // Importa tu pantalla principal para volver

class NotificacionesWidget extends StatefulWidget {
  const NotificacionesWidget({super.key});

  @override
  State<NotificacionesWidget> createState() => _NotificacionesWidgetState();
}

class _NotificacionesWidgetState extends State<NotificacionesWidget> {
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
                      children: const [
                        Icon(Icons.notifications_active_outlined,
                            color: Color(0xFF00457A), size: 28),
                        SizedBox(width: 8),
                        Text(
                          'NOTIFICACIONES',
                          style: TextStyle(
                            color: Color(0xFF00457A),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Sección: Miércoles 20 Abril
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'MIÉRCOLES 20 ABRIL',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _cardNotificacion(
                      'NOTA ACTUALIZADA',
                      [
                        'BIOLOGÍA MECÁNICA',
                        'AGL203',
                        'CRISANTO LUQUE 203',
                        'MAURICIO TORRES',
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Sección: Lunes 19 Abril
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'LUNES 19 ABRIL',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _cardNotificacion(
                      'NOTA ACTUALIZADA',
                      [
                        'PROGRAMACIÓN III',
                        'AGL303',
                        'CRISANTO LUQUE 903',
                        'LUCÍA GÓMEZ',
                      ],
                    ),
                    const SizedBox(height: 10),

                    _cardNotificacion(
                      'CORREO RECIBIDO',
                      [
                        'LUCÍA GÓMEZ',
                        'TELECOMUNICACIONES',
                      ],
                    ),
                    const SizedBox(height: 10),

                    _cardNotificacion(
                      'CORREO RECIBIDO',
                      [
                        'MAURICIO TORRES',
                        'GESTIÓN EMPRESARIAL',
                      ],
                    ),

                    const SizedBox(height: 25),

                    // Botón para volver
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const InicioWidget(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.arrow_back_ios_new,
                            size: 16, color: Colors.white),
                        label: const Text(
                          'Volver',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00457A),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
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

  // Widget para las tarjetas de notificaciones
  Widget _cardNotificacion(String titulo, List<String> lineas) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF00457A), width: 1.2),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.email_outlined, color: Color(0xFF00457A), size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    color: Color(0xFF00457A),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                ...lineas.map(
                  (linea) => Text(
                    linea,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 13,
                    ),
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

