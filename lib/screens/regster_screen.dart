import 'package:demo/provider/auth_provider.dart';
import 'package:demo/screens/log_in_screen.dart';
import 'package:demo/wedgts/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegsterScreen extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RegsterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var project = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                /// Top Image
                Center(child: Icon(Icons.masks_sharp, size: 80)),

                const SizedBox(height: 5),

                const Text(
                  "Register",
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 5),

                Text(
                  "Please register to Login.",
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                ),

                const SizedBox(height: 10),

                CustomText(
                  controller: nameController,
                  label: "Username",
                  prefixIcon: Icons.person_outline,
                  sufixIcon: Icons.import_contacts,
                ),
                const SizedBox(height: 10),

                CustomText(
                  controller: emailController,
                  label: "Email",
                  prefixIcon: Icons.email_outlined,
                  sufixIcon: Icons.import_contacts,
                ),
                const SizedBox(height: 10),

                CustomText(
                  controller: phoneController,
                  label: "Phone",
                  prefixIcon: Icons.phone_outlined,
                  sufixIcon: Icons.import_contacts,
                ),
                const SizedBox(height: 10),

                CustomText(
                  controller: passwordController,
                  label: "Password",
                  prefixIcon: Icons.lock_outline,
                  obscure: true,
                  sufixIcon: Icons.visibility_off_outlined,
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        bool success = await project.userRegister(
                          name: nameController.text,
                          email: emailController.text,
                          phone: phoneController.text,
                          password: passwordController.text,
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(project.auth?.message ?? ""),
                            backgroundColor: success
                                ? Colors.blueGrey
                                : Colors.redAccent,
                          ),
                        );

                        if (success) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => LogInScreen()),
                          );
                        }
                      }
                    },
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have account? ",
                        style: TextStyle(color: Colors.grey),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => LogInScreen()),
                          );
                        },
                        child: const Text(
                          "Sign In",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
