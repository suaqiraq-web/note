import 'package:flutter/material.dart';
import 'package:note/app/Approutes.dart';
import 'package:note/core/contants/Appstring.dart';
import 'package:note/core/theme/Textstyle.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    init();
    super.initState();
  }

  Future<void> init() async {
    await Future.delayed(Duration(seconds: 2));
    const CircularProgressIndicator();
    Navigator.pushReplacementNamed(context, Routes.home);
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        children: [
          SizedBox(height: 200),
          Text(Appstring.splash, style: Textstyle.text26bold),
          SizedBox(height: 60),
          Image.asset(
            "assets/images/logo/logo.png",
            height: 90,
            width: 90,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }
}
