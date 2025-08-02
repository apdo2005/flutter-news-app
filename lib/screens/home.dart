import 'package:flutter/material.dart';
import 'package:news_application/compnents/categoryList_view.dart';
import 'package:news_application/compnents/news_list_view_builder.dart';
class Home_screen extends StatelessWidget {
  const Home_screen({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
          appBar: AppBar(
              centerTitle: true,
              scrolledUnderElevation: 0,
              elevation: 0,
              backgroundColor: Colors.white,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'News',
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Cloud',
                    style: TextStyle(
                        color: Colors.deepOrange,
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              )),

          /// body:  CustomScrollView(
// slivers: [
//   SliverToBoxAdapter(child: CategorylistView(),),
//   Newslistview(),
//  ],    )
          body: CustomScrollView(
             slivers: [
             SliverToBoxAdapter(child: CategorylistView(),),
             News_listveiw_builder(category: 'general',),
             ],
          ),
        ));
  }
}
