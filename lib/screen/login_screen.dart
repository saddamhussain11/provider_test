import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/provider/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('Login Example'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              TextFormField(
                controller: emailController,
                // obscureText: isvisible.value,
                decoration: InputDecoration(hintText: 'Enter email'),
              ),
              TextFormField(
                controller: passwordController,
                // obscureText: isvisible.value,
                decoration: InputDecoration(hintText: 'Enter pasword'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  auth.login(
                    emailController.text.toString(),
                    passwordController.text.toString(),
                  );
                },
                child: auth.isLoading
                    ? CircularProgressIndicator()
                    : Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
