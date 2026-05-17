import 'package:flutter/material.dart';
import 'package:note/core/theme/Textstyle.dart';
import 'package:note/features/magazines/data/local/sqflte.dart';
import 'package:note/features/magazines/presentation/pages/home.dart';
import 'package:note/features/magazines/presentation/widgets/appbar.dart';

class Adddata extends StatefulWidget {
  const Adddata({super.key, required this.notelist});
  final List notelist;

  @override
  State<Adddata> createState() => _AdddataState();
}

class _AdddataState extends State<Adddata> {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController notes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: Appbaradd(
        ontap: () async {
          int response = await Db().insert("notes", {
            "title": title.text,
            "note": notes.text,
          });

          setState(() {});

          if (response > 0) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => Home()),
              (route) => false,
            );
          }
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                key: formkey,
                child: Stack(
                  children: [
                    Column(
                      children: [
                        TextFormField(
                          controller: title,
                          maxLength: 30,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(15),
                            hintText: 'Title Notes ...',

                            hintStyle: Textstyle.text18bold,

                            border: InputBorder.none,
                          ),
                        ),
                        TextFormField(
                          controller: notes,
                          maxLines: null,
                          minLines: 20,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.all(15),

                            hintText: 'Notes ...',
                            hintStyle: Textstyle.text16bold.copyWith(
                              fontWeight: FontWeight.w200,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 250,
                      left: 100,
                      child: Opacity(
                        opacity: 0.1,
                        child: Image.asset(
                          "assets/images/notes.png",
                          height: 150,
                        ),
                      ),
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
