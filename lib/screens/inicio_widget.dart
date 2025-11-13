import 'package:flutter/material.dart';
import 'package:mi_app_figma/screens/calificaciones_widget.dart';
import 'package:mi_app_figma/screens/gestionadministrativa_widget.dart';
import 'package:mi_app_figma/screens/historialacademico_widget.dart';
import 'package:mi_app_figma/screens/horario_widget.dart'; 
import 'package:mi_app_figma/screens/notificaciones_widget.dart'; 
import 'package:mi_app_figma/screens/materiayprofe_widget.dart';
import 'package:mi_app_figma/screens/perfilestudiante_widget.dart';
import 'package:mi_app_figma/screens/recuersosvirtuales_windget.dart';
import 'package:mi_app_figma/screens/ubicacionsalones_widget.dart'; 


class InicioWidget extends StatefulWidget {
  const InicioWidget({super.key});

  @override
  State<InicioWidget> createState() => _InicioWidgetState();
}

class _InicioWidgetState extends State<InicioWidget> {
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
                    // Logo
                    Container(
                      width: 230,
                      height: 100,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/Image1.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Información del estudiante
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundImage:
                              AssetImage('assets/images/user.png'), // tu imagen
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Nombre del Estudiante: Alberto Benavidez',
                                style: TextStyle(
                                  color: Color(0xFF00457A),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                'Código: 109922',
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'Estado: Activo',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      '¿QUÉ DESEAS VER HOY?',
                      style: TextStyle(
                        color: Color(0xFF00457A),
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Mukta Mahee',
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Opciones del menú
                    _menuButton(
                        Icons.schedule_outlined, 'Consultar horario de clases'),
                    _menuButton(Icons.notifications_active_outlined,
                        'Recibir notificaciones académicas'),
                    _menuButton(Icons.location_on_outlined,
                        'Consultar ubicación de salones'),
                    _menuButton(Icons.people_alt_outlined,
                        'Ver materias inscritas y profesores'),
                    _menuButton(Icons.grade_outlined,
                        'Consultar calificaciones'),
                    _menuButton(Icons.history_edu_outlined,
                        'Acceso a historial académico'),
                    _menuButton(
                        Icons.menu_book_outlined, 'Acceso a recursos virtuales'),
                    _menuButton(
                        Icons.settings_outlined, 'Gestión administrativa'),
                    _menuButton(Icons.person_outline, 'Perfil estudiante'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget para los botones del menú
  Widget _menuButton(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton.icon(
          onPressed: () {
            // Aquí manejas cada botón según su nombre
            if (label == 'Consultar horario de clases') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HorarioWidget(),
                ),
              );
            } if (label == 'Recibir notificaciones académicas') {
              Navigator.pushReplacement(
                context,
                 MaterialPageRoute(
                  builder: (context) => NotificacionesWidget(),
                ),
              );
              // Aquí puedes poner la navegación más 
               } if (label == 'Consultar ubicación de salones') {
              Navigator.pushReplacement(
                context,
                 MaterialPageRoute(
                  builder: (context) => UbicacionSalonesWidget(),
                ),
              );
            } if (label == 'Ver materias inscritas y profesores') {
              Navigator.pushReplacement(
                context,
                 MaterialPageRoute(
                  builder: (context) => MateriasProfesoresWidget(),
                ),
              );

            } if (label == 'Consultar calificaciones') {
              Navigator.pushReplacement(
                context,
                 MaterialPageRoute(
                  builder: (context) => CalificacionesWidget(),
                ),
              );
              
            } if (label == 'Acceso a historial académico') {
              Navigator.pushReplacement(
                context,
                 MaterialPageRoute(
                  builder: (context) => HistorialAcademicoWidget(),
                ),
              );
            } if (label == 'Acceso a recursos virtuales') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => RecursosVirtualesWidget(),
                ),
              );
            }if (label == 'Gestión administrativa') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => GestionAdministrativaWidget(),
                ),
              );
            } if (label == 'Perfil estudiante') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => PerfilEstudianteWidget(),
                ),
              );
            } 
          },
          icon: Icon(icon, color: const Color(0xFF00457A)),
          label: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF00457A),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFF00457A), width: 1.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 2,
            alignment: Alignment.centerLeft,
          ),
        ),
      ),
    );
  }
}

