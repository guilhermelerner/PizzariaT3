import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../components/custom_text_field.dart';
import '../components/password_strength_bar.dart';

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
  String _password = "";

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
                
                CustomTextField(
                  controller: _nameController,
                  label: "Nome Completo",
                  prefixIcon: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Por favor, insira seu nome.';
                    if (value.trim().split(' ').length < 2) return 'Digite seu nome e sobrenome.';
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                CustomTextField(
                  controller: _emailController,
                  label: "Email",
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'O email é obrigatório.';
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Digite um email válido.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                CustomTextField(
                  controller: _passController,
                  label: "Senha",
                  prefixIcon: Icons.lock,
                  obscureText: true,
                  onChanged: (val) {
                    setState(() {
                      _password = val; 
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'A senha é obrigatória.';
                    if (value.length < 6) return 'Mínimo de 6 caracteres.';
                    return null;
                  },
                ),
                
                PasswordStrengthBar(password: _password),
                const SizedBox(height: 15),
                CustomTextField(
                  controller: _confirmPassController,
                  label: "Confirmar Senha",
                  prefixIcon: Icons.lock_outline,
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Confirme sua senha.';
                    if (value != _passController.text) return 'As senhas não conferem.';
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
        if (e.code == 'email-already-in-use') msg = "Email já cadastrado.";
        if (e.code == 'weak-password') msg = "Senha muito fraca.";
        if (e.code == 'invalid-email') msg = "Email inválido.";
        
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
      } catch (e) {
        if (!mounted) return;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erro: $e"), backgroundColor: Colors.red));
      }
    }
  }
}