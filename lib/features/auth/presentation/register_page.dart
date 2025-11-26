import 'package:flutter/material.dart';
import 'package:proyecto/core/widgets/custom_input.dart';
import 'package:proyecto/features/auth/data/auth_repository_impl.dart';
import 'package:proyecto/features/auth/domain/usuario.dart';


class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final nombre = TextEditingController();
  final apellido = TextEditingController();
  final email = TextEditingController();
  final telefono = TextEditingController();
  final password = TextEditingController();

  final repo = AuthRepositoryImpl();

  void _register(BuildContext context) async {
    final user = Usuario(
      nombre: nombre.text,
      apellido: apellido.text,
      email: email.text,
      telefono: telefono.text,
      password: password.text,
    );

    await repo.register(user);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Usuario registrado con éxito")),
    );

    // Vuelve al login después de registrar
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,

      appBar: AppBar(
        title: const Text("Crear cuenta"),
        backgroundColor: Colors.deepPurple,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              // ICONO
              Icon(Icons.person_add_alt_1, 
                size: 80, 
                color: Colors.deepPurple.shade400
              ),

              const SizedBox(height: 15),

              // TÍTULO
              Text(
                "Regístrate",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple.shade700,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Completa tus datos para crear tu cuenta",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.deepPurple.shade300,
                ),
              ),

              const SizedBox(height: 35),

              // CAMPOS
              CustomInput(
                controller: nombre,
                label: "Nombre",
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 12),

              CustomInput(
                controller: apellido,
                label: "Apellido",
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 12),

              CustomInput(
                controller: email,
                label: "Email",
                keyboard: TextInputType.emailAddress,
                icon: Icons.email_outlined,
              ),
              const SizedBox(height: 12),

              CustomInput(
                controller: telefono,
                label: "Teléfono",
                keyboard: TextInputType.phone,
                icon: Icons.phone_outlined,
              ),
              const SizedBox(height: 12),

              CustomInput(
                controller: password,
                label: "Password",
                isPassword: true,
                icon: Icons.lock_outline,
              ),

              const SizedBox(height: 25),

              // BOTÓN REGISTRARSE
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () => _register(context),
                  child: const Text(
                    "Registrarse",
                    style: TextStyle(fontSize: 18,color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // VOLVER A LOGIN
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "¿Ya tienes cuenta? Inicia sesión",
                  style: TextStyle(
                    color: Colors.deepPurple.shade700,
                    fontSize: 15,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
