import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:note/app/Approutes.dart';
import 'package:note/core/contants/Appstring.dart';
import 'package:note/core/theme/Appcolors.dart';
import 'package:note/core/theme/Textstyle.dart';
//-------------------------  Home Appbar  -----------------------
class Appbarhome extends StatelessWidget implements PreferredSizeWidget {
  const Appbarhome({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Appcolors.yellowAccent,
      elevation: 0,
      scrolledUnderElevation: 0,

      title: Row(
        children: [
          Container(),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 25.0),
            child: Text(Appstring.appName, style: Textstyle.text20bold),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: InkWell(
              onTap: () {},
              child: SvgPicture.asset(
                "assets/images/icons/grid_view.svg",
                color: Colors.black,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

//-------------------------  Add Appbar  -----------------------
class Appbaradd extends StatefulWidget implements PreferredSizeWidget {
  const Appbaradd({super.key, required this.ontap});
  final VoidCallback ontap;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  State<Appbaradd> createState() => _AppbaraddState();
}

class _AppbaraddState extends State<Appbaradd> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,

      backgroundColor: Appcolors.yellowAccent,
      elevation: 0,
      scrolledUnderElevation: 0,

      title: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.0),
            child: InkWell(
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.home,
                  (route) => false,
                );
              },
              child: Container(
                height: MediaQuery.of(context).size.height * 0.05,
                width: 40,
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new_outlined,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Spacer(),
          Text(Appstring.appName, style: Textstyle.text20bold),
          Spacer(),
          Padding(
            padding: EdgeInsets.only(top: 2.0),
            child: InkWell(
              onTap: widget.ontap,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
                width: 40,
                child: Icon(Icons.check, color: Colors.black, size: 27),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//-------------------------  Edit Appbar  -----------------------
class Appbaredit extends StatefulWidget implements PreferredSizeWidget {
  const Appbaredit({super.key, required this.ontap});
  final VoidCallback ontap;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  State<Appbaredit> createState() => _AppbareditState();
}
class _AppbareditState extends State<Appbaredit> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,

      backgroundColor: Appcolors.yellowAccent,
      elevation: 0,
      scrolledUnderElevation: 0,

      title: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.0),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: MediaQuery.of(context).size.height * 0.05,
                width: 40,
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new_outlined,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Spacer(),
          Text(Appstring.appName, style: Textstyle.text20bold),
          Spacer(),
          Padding(
            padding: EdgeInsets.only(top: 2.0),
            child: InkWell(
              onTap: widget.ontap,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
                width: 40,
                child: Icon(Icons.edit_document, color: Colors.black, size: 27),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


//-------------------------  Trash Appbar  -----------------------

class Appbartrash extends StatefulWidget implements PreferredSizeWidget {
  const Appbartrash({super.key});

  @override
  State<Appbartrash> createState() => _AppbartrashState();
  
  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _AppbartrashState extends State<Appbartrash> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      
      backgroundColor: Appcolors.yellowAccent,
      elevation: 0,
      scrolledUnderElevation: 0,

      title: Row(
        children: [
                    Padding(
            padding: EdgeInsets.only(top: 4.0),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 40.0),
            child: Text(Appstring.appName, style: Textstyle.text20bold),
          ),
          Spacer(),
        Container()
        ],
      ),
    );
  }
}
