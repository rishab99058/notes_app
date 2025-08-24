import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:frontend/features/auth/pages/signUp.dart';
import 'package:frontend/theme/inputDecoirationTheme.dart';

// **define-ocg**: This is a boilerplate example for a StatefulWidget
class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  static Route route() {
    return MaterialPageRoute<void>(builder: (_) => const LoginWidget());
  }

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    // formKey.currentState!.validate();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(15.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Log In",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),

              
              TextFormField(
                controller: emailController,
                decoration: commonInputDecoration.copyWith(labelText: "Email"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email cannot be empty";
                  }
                  // Simple email regex validation
                  final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                  if (!emailRegex.hasMatch(value.trim())) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10.0),
              TextFormField(
                controller: passwordController,
                decoration: commonInputDecoration.copyWith(
                  labelText: "Password",
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Password cannot be empty";
                  }
                  if (value.trim().length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () {
    if (formKey.currentState!.validate()) {
      // All fields are valid, proceed with signup
      print("Form is valid, proceed");
    } else {
      // One or more fields are invalid, error texts will show automatically
      print("Validation failed");
    }
  },
                child: const Text(
                  "Create Account",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              const SizedBox(height: 20.0),
              RichText(
                text: TextSpan(
                  text: "Do not have account? ",
                  style: TextStyle(color: Colors.black), 
                  children: [
                    TextSpan(
                      text: "Create Account",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // Your navigation or onPressed logic here
                         Navigator.of(context).push(SignUpWidget.route());

                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
