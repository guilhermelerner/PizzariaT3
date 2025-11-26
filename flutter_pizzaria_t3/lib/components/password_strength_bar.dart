import 'package:flutter/material.dart';

class PasswordStrengthBar extends StatelessWidget {
  final String password;

  const PasswordStrengthBar({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox.shrink();

    double strength = 0;
    String text = "";
    Color color = Colors.grey;

    if (password.length < 6) {
      strength = 0.1;
      text = "Muito Curta";
      color = Colors.red;
    } else {
      strength += 0.2;
      if (RegExp(r'[0-9]').hasMatch(password)) strength += 0.2;
      if (RegExp(r'[A-Z]').hasMatch(password)) strength += 0.2;
      if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) strength += 0.2;
      if (password.length > 8) strength += 0.2;

      if (strength <= 0.4) {
        text = "Fraca";
        color = Colors.redAccent;
      } else if (strength <= 0.7) {
        text = "Média";
        color = Colors.orange;
      } else {
        text = "Forte";
        color = Colors.green;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: strength,
          backgroundColor: Colors.grey[300],
          color: color,
          minHeight: 5,
        ),
        const SizedBox(height: 5),
        Text(
          "Força da senha: $text",
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}