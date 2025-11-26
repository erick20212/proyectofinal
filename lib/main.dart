import 'package:flutter/material.dart';
import 'features/auth/presentation/register_page.dart';
import 'features/auth/presentation/login_page.dart';
import 'core/widgets/main_nav_page.dart';   // 👈 tu bottom nav

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Auth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      routes: {
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/main': (context) => const MainNavPage(),   // 👈 AQUÍ ES DONDE NAVEGAS
      },

      home: LoginPage(),  // 👈 Siempre empieza en login
    );
  }
}
