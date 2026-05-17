import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:note/app/Approutes.dart';
import 'package:note/core/theme/Textstyle.dart';

class drawer extends StatefulWidget {
  const drawer({super.key, required this.trashnote});
  final List trashnote ;

  @override
  State<drawer> createState() => _drawerState();
}

class _drawerState extends State<drawer> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: 22),
      children: [
        Text('Your Notes', style: Textstyle.text22bold),
        SizedBox(height: 20),
        ListTile(
          title: Row(
            children: [
              SizedBox(width: 10),
              SvgPicture.asset(
                "assets/images/icons/edit_square.svg",
                height: 18,
              ),
              SizedBox(width: 20),
              Text('Notes', style: Textstyle.text16bold),
            ],
          ),
          onTap: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.home,
              (route) => false,
            );
          },
        ),
        ListTile(
          title: Row(
            children: [
              SizedBox(width: 10),
              SvgPicture.asset("assets/images/icons/add_box.svg", height: 18),
              SizedBox(width: 20),
              Text('Create new', style: Textstyle.text16bold),
            ],
          ),
          onTap: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.adddata,
              (route) => false,
            );
          },
        ),
        ListTile(
          title: Row(
            children: [
              SizedBox(width: 10),
              SvgPicture.asset(
                "assets/images/icons/delete_forever.svg",
                height: 18,
              ),
              SizedBox(width: 20),
              Text('Trash', style: Textstyle.text16bold),
            ],
          ),
          onTap: () {
            Navigator.pushNamed(
              context,
              Routes.trashnote,
              arguments: {"trashnote": widget.trashnote},
            );
          },
        ),
        ListTile(
          title: Row(
            children: [
              SizedBox(width: 10),
              SvgPicture.asset("assets/images/icons/setting.svg", height: 18),
              SizedBox(width: 20),
              Text('Setting', style: Textstyle.text16bold),
            ],
          ),
          onTap: null,
        ),
        ListTile(
          title: Row(
            children: [
              SizedBox(width: 10),
              SvgPicture.asset("assets/images/icons/help.svg", height: 18),
              SizedBox(width: 20),
              Text('Help', style: Textstyle.text16bold),
            ],
          ),
          onTap: null,
        ),
      ],
    );
  }
}
