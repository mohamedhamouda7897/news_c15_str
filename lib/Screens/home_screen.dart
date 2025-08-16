import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c15_str/Screens/home_page.dart';
import 'package:news_c15_str/Screens/widgets/app_drawer.dart';
import 'package:news_c15_str/models/category_model.dart';

import 'news_page.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HOMESCREEN";

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: GoogleFonts.aBeeZee(fontSize: 20, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),
        ],
      ),
      drawer: AppDrawer(onClick: onDrawerClicked),
      body: id == null ? HomePage(onClick: onClick) : NewsPage(catId: id!),
    );
  }

  String? id;

  onDrawerClicked(data) {
    if (data == "101") {
      id = null;
    }
    Navigator.pop(context);
    setState(() {});
  }

  onClick(data) {
    id = data;
    setState(() {});
  }
}
