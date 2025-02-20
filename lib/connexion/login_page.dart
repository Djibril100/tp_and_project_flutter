import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLoading = false;
  String? errorMessage;
  String? successMessage;
  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
        errorMessage = null;
        successMessage = null;
      });
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        setState(() {
          successMessage = "Connexion réussie 🎉";
          isLoading = false;
        });
        debugPrint("Connexion réussie !");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Connexion réussie !")),
        );
        context.go('/bars/restaurant');
      } on FirebaseAuthException catch (e) {
        debugPrint("Erreur Firebase Auth: ${e.code} - ${e.message}");
        setState(() {
          isLoading = false;
          switch (e.code) {
            case 'user-not-found':
              errorMessage = "Aucun utilisateur trouvé avec cet email.";
              break;
            case 'wrong-password':
              errorMessage = "Mot de passe incorrect.";
              break;
            case 'invalid-email':
              errorMessage = "Format d'email invalide.";
              break;
            case 'too-many-requests':
              errorMessage = "Trop de tentatives. Réessaie plus tard.";
              break;
            case 'network-request-failed':
              errorMessage = "Vérifie ta connexion Internet.";
              break;
            case 'operation-not-allowed':
              errorMessage = "Authentification désactivée dans Firebase.";
              break;
            default:
              errorMessage = "Erreur inconnue : ${e.message}";
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage!)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: const Text(
          "Login",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un email';
                  }
                  return null;
                },
                decoration: const InputDecoration(hintText: "Email"),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un mot de passe';
                  }
                  return null;
                },
                obscureText: true,
                decoration: const InputDecoration(hintText: "Mot de passe"),
              ),
              const SizedBox(height: 10),
              if (successMessage != null)
                Text(successMessage!,
                    style: const TextStyle(color: Colors.green)),
              if (errorMessage != null)
                Text(errorMessage!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 10),
              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _login,
                      child: const Text("Login"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
