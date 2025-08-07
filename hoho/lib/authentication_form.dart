import 'package:flutter/material.dart';
import 'package:hoho/authentication.dart';

class AuthenticationForm extends StatefulWidget {
  const AuthenticationForm({super.key});

  @override
  State<AuthenticationForm> createState() => _AuthenticationFormState();
}

class _AuthenticationFormState extends State<AuthenticationForm> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  String fName = '';
  String lname = '';
  bool isLogin = true;

  void changeIsLoginValue() {
    setState(() {
      isLogin = !isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sign Up / Log in',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.cyan,
      ),
      body: Form(
        key:
            _formKey, // ✅ Moved formKey here (it was wrongly on Container before)
        child: Container(
          margin: const EdgeInsets.all(20),
          child: Column(
            children: [
              if (!isLogin)
                TextFormField(
                  key: const ValueKey('First Name'),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    hintText: 'Enter First Name',
                  ),
                  validator: (val) {
                    if (val == null || val.trim().length < 2) {
                      return 'Please enter a valid first name';
                    }
                    return null;
                  },
                  onSaved: (val) {
                    fName = val!.trim();
                  },
                ),
              if (!isLogin)
                TextFormField(
                  key: const ValueKey('Last Name'),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    hintText: 'Enter Last Name',
                  ),
                  validator: (val) {
                    if (val == null || val.trim().length < 2) {
                      return 'Please enter a valid last name';
                    }
                    return null;
                  },
                  onSaved: (val) {
                    lname = val!.trim();
                  },
                ),
              TextFormField(
                key: const ValueKey('password'),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.password_rounded),
                  hintText: 'Enter Password',
                ),
                obscureText: true,
                validator: (val) {
                  if (val == null || val.trim().length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
                onSaved: (val) {
                  password = val!.trim();
                },
              ),
              TextFormField(
                key: const ValueKey('Email'),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.email_rounded),
                  hintText: 'Enter Email',
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty || !val.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
                onSaved: (val) {
                  email = val!.trim();
                },
              ),
              const SizedBox(height: 80),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      if (isLogin) {
                        AuthenticationFunctions().signin(email, password);
                      } else {
                        AuthenticationFunctions.signUp(
                          context,
                          email,
                          password,
                        );
                      }
                    }
                  },
                  child: Text(isLogin ? "Login" : "Sign Up"),
                ),
              ),
              TextButton(
                onPressed: changeIsLoginValue,
                child: Text(
                  isLogin
                      ? 'Donot have an account? Sign up'
                      : 'Already have an account? Log in',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
