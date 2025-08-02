import 'package:flutter/material.dart';
import 'package:news_application/compnents/news_tile.dart';
import 'package:news_application/models/Articles_model.dart';

class Newslistview extends StatelessWidget {
  Newslistview({super.key, required this.articles});
  @override
  List<ArticlesModel> articles;
  @override
  Widget build(BuildContext context) {
    // return ListView.builder(
    //   physics: const NeverScrollableScrollPhysics(),
    //   scrollDirection: Axis.vertical,
    //   itemCount: 5,
    //   itemBuilder: (context, index) => newstile(),
    //   shrinkWrap: false,
    // );
    // return SliverList(
    //   delegate: SliverChildBuilderDelegate(childCount: 14, (Context, index) {
    //     return newstile();
    //   }),
    // );
///////////////////////////////////////////
    // return   SliverList.builder(
    //         itemBuilder: (context, index) {
    //           return newstile(
    //             articleModel: articles[index],
    //           );
    //         },
    //         itemCount: articles.length,
    //       );
    return SliverList(
        delegate: SliverChildBuilderDelegate(
      childCount: articles.length,
      (context, index) {
        return newstile(articleModel: articles[index]);
      },
    ));
  }
}
