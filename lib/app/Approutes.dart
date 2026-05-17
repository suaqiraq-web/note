import 'package:flutter/material.dart';
import 'package:note/features/magazines/presentation/pages/adddata.dart';
import 'package:note/features/magazines/presentation/pages/editdata.dart';
import 'package:note/features/magazines/presentation/pages/home.dart';
import 'package:note/features/magazines/presentation/pages/splashscreen.dart';
import 'package:note/features/magazines/presentation/pages/trashnote.dart';

class Routes {
  static const home = 'home';
  static const sp = 'sp';
  static const adddata = 'adddata';
  static const editdata = 'editdata';
  static const trashnote = 'trashnote';
}

class AppRoute {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.sp:
        return MaterialPageRoute(builder: (_) => sp());

      case Routes.home:
        return MaterialPageRoute(builder: (_) => Home());

      case Routes.adddata:
        return MaterialPageRoute(builder: (_) => Adddata(notelist: []));

      case Routes.editdata:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => Editdata(
            note: args["note"],
            title: args["title"],
            id: args["id"],
          ),
        );

      case Routes.trashnote:
        final args = settings.arguments as Map<String, dynamic>?;

        if (args == null) {
          return MaterialPageRoute(builder: (_) => Home());
        }

        return MaterialPageRoute(
          builder: (_) => Trashnote(trashnote: args["trashnote"]),
        );

      default:
        return MaterialPageRoute(builder: (_) => Home());
    }
  }
}
