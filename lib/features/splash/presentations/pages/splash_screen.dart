import 'package:flutter/material.dart';
import 'package:mobile/features/splash/presentations/cubit/splash_cubit.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SplashCubit {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/splash.png'),
            Text('Nafanesia Work'),
            Text('Engineering Excellence'),
          ],
        ),
      ),
    );
  }
}
