import 'package:flutter/material.dart';
import 'package:note/core/theme/Appcolors.dart';
import 'package:note/core/theme/Textstyle.dart';
import 'package:note/features/magazines/data/local/sqflte.dart';
import 'package:note/features/magazines/presentation/widgets/appbar.dart';
import 'package:note/features/magazines/presentation/widgets/cardhome.dart';
import 'package:note/features/magazines/presentation/widgets/drawer.dart';

class Trashnote extends StatefulWidget {
  const Trashnote({super.key, required this.trashnote});
  final List trashnote;

  @override
  State<Trashnote> createState() => _TrashnoteState();
}

class _TrashnoteState extends State<Trashnote> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Appcolors.white,
      appBar: Appbartrash(),
      drawer: Drawer(
        width: 270,
        backgroundColor: Appcolors.white,
        child: drawer(trashnote: widget.trashnote),
      ),
      body: Stack(
        children: [
          ListView(
            children: [
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.65,
                  ),
                  itemCount: widget.trashnote.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/trash.png",
                                  height: 40,
                                ),
                              ],
                            ),
                            content: Text(
                              "You want to delete this note for ever?",
                              textAlign: TextAlign.center,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () async {
                                  int response = await Db().insert("notes", {
                                    "title": widget.trashnote[index]["title"],
                                    "note": widget.trashnote[index]["note"],
                                  });
                                  if (response > 0) {
                                    widget.trashnote.removeAt(index);
                                    Navigator.pop(context);
                                    setState(() {});
                                  }
                                },
                                child: Text(
                                  "Recovery",
                                  style: Textstyle.text12bold.copyWith(
                                    color: Appcolors.green,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  widget.trashnote.removeAt(index);
                                  Navigator.pop(context);
                                  setState(() {});
                                },
                                child: Text(
                                  "Delete",
                                  style: Textstyle.text12bold.copyWith(
                                    color: Appcolors.error,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Cardhome(
                        title: widget.trashnote[index]["title"],
                        subtitle: widget.trashnote[index]["note"],
                        notelist: widget.trashnote,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            child: Container(
              height: 1,
              width: MediaQuery.of(context).size.width,

              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 1), // changes position of shadow
                  ),
                ],
              ),
            ),
          ),
          widget.trashnote.isEmpty ?  Center(
            child: Positioned(
              top: 0,
              child: Text("Not Found Notes", style: Textstyle.text16bold.copyWith(fontWeight: FontWeight.w200, color: Colors.grey.shade500),),
            ),
          ): SizedBox(),
        ],
      ),
    );
  }
}
