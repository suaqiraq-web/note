import 'package:flutter/material.dart';
import 'package:note/core/theme/Appcolors.dart';
import 'package:note/features/magazines/presentation/widgets/splash.dart';

class sp extends StatefulWidget{
  const sp({super.key});

  @override
  State<sp> createState() => _spState();
}

class _spState extends State<sp> {
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Appcolors.yellowAccent,
      body: Splash(),
    );
  }
}