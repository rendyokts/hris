import 'package:flutter/material.dart';
import 'package:mobile/features/auth/presentations/cubit/login_cubit.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with LoginCubit {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => onLoginPressed(),
              child: Text('Login'),
            ),
            ElevatedButton(
              onPressed: () => onRegisterPressed(),
              child: Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}
