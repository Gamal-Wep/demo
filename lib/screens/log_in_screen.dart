import 'package:demo/provider/auth_provider.dart';
import 'package:demo/screens/homeScreen.dart';
import 'package:demo/screens/regster_screen.dart';
import 'package:demo/wedgts/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LogInScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();
  LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Icon(Icons.home, size: 90),
            SizedBox(height: 30),
            Text("Login", style: TextStyle(fontWeight: .bold, fontSize: 30)),
            SizedBox(height: 50),
            CustomText(
              label: 'email',
              controller: email,
              prefixIcon: Icons.lock,
              sufixIcon: Icons.lock,
            ),
            SizedBox(height: 20),
            CustomText(
              label: 'password',
              controller: password,
              prefixIcon: Icons.lock,
              sufixIcon: Icons.lock,
              obscure: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final success = await provider.userLogin(
                    email: email.text,
                    password: password.text,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(provider.auth?.message ?? "try again"),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
            Center(
              child: Row(
                children: [
                  SizedBox(height: 40),
                  Text("Don`t have account "),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegsterScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "SignUp",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
