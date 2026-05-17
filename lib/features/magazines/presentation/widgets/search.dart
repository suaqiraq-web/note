import 'package:flutter/material.dart';
import 'package:note/core/theme/Appcolors.dart';
import 'package:note/core/theme/Textstyle.dart';

class Search extends StatefulWidget{
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      padding:  EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Colors.grey[200],
        
      ),
      child: TextField(
          decoration: InputDecoration(
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search,size: 25,),
            contentPadding: const EdgeInsets.all(15),
            hintText: 'Search',
            hintStyle: Textstyle.text16bold.copyWith(color: Appcolors.grey),
        )),
    );
  }
}