import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'src/presentation/pages/login_page.dart';
import 'src/presentation/pages/home_page.dart';
import 'src/presentation/pages/second_responsive_page.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ResponsiveApp',

      // 🔧 Aquí se configura el paquete responsive_framework
      // Permite escalar y adaptar la interfaz automáticamente
      // según el tamaño del dispositivo (móvil, tablet, escritorio).
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1200, name: DESKTOP),
          const Breakpoint(start: 1201, end: double.infinity, name: 'XL'),
        ],
      ),

      // 📍 Pantalla inicial: Login con credenciales predefinidas
      initialRoute: '/login',

      // 🗺️ Rutas del proyecto
      routes: {
        '/login': (_) => const LoginPage(),   // Login con imagen de fondo
        '/home': (_) => const HomePage(),     // Grid de productos responsivo
        '/second': (_) => const SecondResponsivePage(), // Texto + imagen flexible
      },
    );
  }
}
