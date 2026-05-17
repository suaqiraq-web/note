import 'package:flutter/material.dart';
import 'package:note/core/theme/Textstyle.dart';

class Cardhome extends StatelessWidget {
  final String title;
  final String subtitle;
  final List notelist ;
  const Cardhome({super.key, required this.title, required this.subtitle, required this.notelist});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 164,
     
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey[400]!,
            blurRadius: 3,
            offset: Offset(3, 3),
          ),
        ],
      ),
      child: ListTile(
        title: Text(
          title,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: notelist.isEmpty ? Textstyle.text18bold.copyWith(color: Colors.grey.shade400) : Textstyle.text18bold,
        ),
        subtitle: Text(
          subtitle,
          overflow: TextOverflow.ellipsis,
          maxLines: subtitle.length > 100 ? 10 : 3,
          style: Textstyle.text12bold,
        ),
      ),
    );
  }
}
