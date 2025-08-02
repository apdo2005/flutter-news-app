import 'package:flutter/material.dart';
import 'package:news_application/screens/home.dart';

void main() {
  runApp(News_app());
}


class News_app extends StatelessWidget {
  const News_app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home_screen());
  }
}
