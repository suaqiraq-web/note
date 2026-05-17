import 'package:flutter/material.dart';
import 'package:note/app/Approutes.dart';

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoute.generateRoute,
      initialRoute: Routes.sp,
    );
  }
}