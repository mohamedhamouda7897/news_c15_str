import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppDrawer extends StatelessWidget {
  Function onClick;
   AppDrawer({super.key,required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      width: MediaQuery.of(context).size.width * .6,
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            width: double.infinity,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 65),
            child: Text("News App", style: GoogleFonts.aBeeZee(fontSize: 24)),
          ),

          GestureDetector(
            onTap: () {
              onClick("101");
            },
            child: Row(
              spacing: 8,
              children: [
                Icon(Icons.home,color: Colors.white,),
                Text(
                  "Go TO HOME",
                  style: GoogleFonts.aBeeZee(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: Colors.white,
          ),
          Text(
            "Theme",
            style: GoogleFonts.aBeeZee(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "Language",
            style: GoogleFonts.aBeeZee(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
