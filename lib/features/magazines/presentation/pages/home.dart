import 'package:flutter/material.dart';
import 'package:note/app/Approutes.dart';
import 'package:note/core/theme/Appcolors.dart';
import 'package:note/core/theme/Textstyle.dart';
import 'package:note/features/magazines/data/local/sqflte.dart';
import 'package:note/features/magazines/presentation/widgets/appbar.dart';
import 'package:note/features/magazines/presentation/widgets/cardhome.dart';
import 'package:note/features/magazines/presentation/widgets/drawer.dart';
import 'package:note/features/magazines/presentation/widgets/search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List notelist = [];
  List trashnote = [];
  bool isEmpty = true;

  Future readData() async {
    List<Map> response = await Db().read("notes");
    notelist.clear();
    notelist.addAll(response);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    readData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.white,
      appBar: Appbarhome(),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: Appcolors.yellowAccent,
        shape: CircleBorder(),
        elevation: 0,
        onPressed: () {
          Navigator.pushNamed(context, Routes.adddata);
        },
        child: Icon(Icons.add, size: 30, color: Appcolors.black),
      ),
      drawer: Drawer(
        width: 270,
        backgroundColor: Appcolors.white,
        child: drawer(trashnote: trashnote,),
      ),
      body: Stack(
        children: [
          ListView(
            children: [
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Search(),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: notelist.isEmpty ? 1 : 0.65,
                  ),
                  itemCount: notelist.isEmpty ? 1 : notelist.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return notelist.isEmpty
                        ? Cardhome(
                            title: notelist.isEmpty
                                ? "Your Notes"
                                : notelist[index]["title"] ?? "",
                            subtitle: notelist.isEmpty
                                ? ""
                                : notelist[index]["note"] ?? "",
                            notelist: notelist,
                          )
                        : InkWell(
                            onLongPress: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/trash.png",
                                        height: 40,
                                      ),
                                    ],
                                  ),
                                  content: Text(
                                    "You want to delete this note?",
                                    textAlign: TextAlign.center,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        "Cancel",
                                        style: Textstyle.text12bold,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () async {
                                        int response = await Db().delete(
                                          "notes",
                                          "id=${notelist[index]["id"]}",
                                        );
                                        trashnote.add(notelist[index]);
                                        if (response > 0) {
                                          readData();
                                          Navigator.pop(context);
                                        }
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
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                Routes.editdata,
                                arguments: {
                                  'note': notelist[index]["note"],
                                  'title': notelist[index]["title"],
                                  'id': notelist[index]["id"],
                                },
                              );
                            },
                            child: Cardhome(
                              title: notelist.isEmpty
                                  ? "Your Notes"
                                  : notelist[index]["title"] ?? "",
                              subtitle: notelist.isEmpty
                                  ? ""
                                  : notelist[index]["note"] ?? "",
                              notelist: notelist,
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
        ],
      ),
    );
  }
}
