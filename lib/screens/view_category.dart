import 'package:flutter/material.dart';
 import 'package:news_application/compnents/news_list_view_builder.dart';
 
class ViewCategory extends StatelessWidget {
     ViewCategory({super.key,required this.category});
   String category;
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  SafeArea(
        child: CustomScrollView(
               slivers: [
              // SliverToBoxAdapter(child: CategorylistView(),),
               News_listveiw_builder(category:category ,),
               ],
            ),
      ),
    );
  }
}