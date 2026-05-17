import 'package:flutter/material.dart';
import 'package:note/core/theme/Textstyle.dart';
import 'package:note/features/magazines/data/local/sqflte.dart';
import 'package:note/features/magazines/presentation/pages/home.dart';
import 'package:note/features/magazines/presentation/widgets/appbar.dart';

class Editdata extends StatefulWidget {
  const Editdata({
    super.key,
    required this.note,
    required this.title,
    required this.id,
  });
  final String note;
  final String title;
  final int id;

  @override
  State<Editdata> createState() => _EditdataState();
}

class _EditdataState extends State<Editdata> {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController notes = TextEditingController();
   
  
  @override
  void initState() {
    super.initState();
    
      title.text = widget.title;
      notes.text = widget.note;
  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: Appbaredit(
        ontap: () async {
          int response = await Db().update("notes", {
            "title": title.text,
            "note": notes.text,
          }, "id = ${widget.id}");
          setState(() {});
          if (response > 0) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => Home()),
              (route) => false,
            );
          }
          setState(() {});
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
