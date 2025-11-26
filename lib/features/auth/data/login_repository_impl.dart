import 'dart:convert';
import 'package:http/http.dart' as http;

import '../domain/login_repository.dart';
import '../domain/usuario_login.dart';
import 'usuario_login_model.dart';

class LoginRepositoryImpl implements LoginRepository {
  final String baseUrl = "http://localhost:8081/api/auth";

  @override
  Future<String> login(UsuarioLogin user) async {
    final model = UsuarioLoginModel(
      email: user.email,
      password: user.password,
    );

    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(model.toJson()),
    );

    final json = jsonDecode(response.body);

    // Suponiendo que responde con {"token": "xxxxx"}
    return json["token"] ?? "";
  }
}
