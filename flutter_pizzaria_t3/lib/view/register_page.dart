import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();
  
  final _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();

  double _passwordStrength = 0;
  String _passwordStrengthText = "";
  Color _passwordStrengthColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastro"),
        backgroundColor: const Color(0xFFCD212A),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                const Icon(Icons.person_add, size: 80, color: Color(0xFFCD212A)),
                const SizedBox(height: 20),
                
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Nome Completo",
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, insira seu nome.';
                    }
                    if (value.trim().split(' ').length < 2) {
                      return 'Digite seu nome e sobrenome.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'O email é obrigatório.';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Digite um email válido (ex: nome@email.com)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: _passController,
                  decoration: const InputDecoration(
                    labelText: "Senha",
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  onChanged: (value) => _checkPasswordStrength(value),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'A senha é obrigatória.';
                    }
                    if (value.length < 6) {
                      return 'A senha deve ter pelo menos 6 caracteres.';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 5),
                if (_passController.text.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LinearProgressIndicator(
                        value: _passwordStrength,
                        backgroundColor: Colors.grey[300],
                        color: _passwordStrengthColor,
                        minHeight: 5,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Força da senha: $_passwordStrengthText",
                        style: TextStyle(color: _passwordStrengthColor, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: _confirmPassController,
                  decoration: const InputDecoration(
                    labelText: "Confirmar Senha",
                    prefixIcon: Icon(Icons.lock_outline),
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirme sua senha.';
                    }
                    if (value != _passController.text) {
                      return 'As senhas não conferem.';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008C45),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: _register,
                    child: const Text("CADASTRAR", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _checkPasswordStrength(String password) {
    double strength = 0;
    String text = "";
    Color color = Colors.grey;

    if (password.isEmpty) {
      strength = 0;
      text = "";
    } else if (password.length < 6) {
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

    setState(() {
      _passwordStrength = strength;
      _passwordStrengthText = text;
      _passwordStrengthColor = color;
    });
  }

  void _register() async {
    if (_formKey.currentState!.validate()) {
      
      showDialog(context: context, barrierDismissible: false, builder: (c) => const Center(child: CircularProgressIndicator()));

      try {
        await _authService.signUp(_emailController.text.trim(), _passController.text.trim());

        if (!mounted) return;
        User? user = FirebaseAuth.instance.currentUser;
        await user?.updateDisplayName(_nameController.text.trim());

        if (!mounted) return;

        Navigator.pop(context); 
        Navigator.pop(context);
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Usuário criado com sucesso!"), backgroundColor: Colors.green),
        );

      } on FirebaseAuthException catch (e) {
        if (!mounted) return;
        
        Navigator.pop(context);
        String msg = "Erro ao cadastrar";
        if (e.code == 'email-already-in-use') msg = "Este email já está cadastrado.";
        if (e.code == 'weak-password') msg = "A senha é muito fraca.";
        if (e.code == 'invalid-email') msg = "O email é inválido.";
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(msg), backgroundColor: Colors.red),
        );
      } catch (e) {
        if (!mounted) return;

        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erro: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }
}