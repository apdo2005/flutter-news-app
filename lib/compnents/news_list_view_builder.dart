import 'package:flutter/material.dart';
import 'package:news_application/compnents/news_listview.dart';
 import 'package:news_application/models/Articles_model.dart';
import 'package:news_application/service/News_service.dart';
 
class News_listveiw_builder extends StatefulWidget {
   News_listveiw_builder({super.key, required this.category});
   String category;
  @override
  State<News_listveiw_builder> createState() => _News_listveiw_builderState();
}

class _News_listveiw_builderState extends State<News_listveiw_builder> {
   @override
   
   var Future;
 
  @override
  void initState() { 
    super.initState();
    Future=NewsService().getNews(category: widget.category);
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticlesModel>>(
      future: Future,
      builder: (context,snapshot){
        if(snapshot.hasData){
       return Newslistview(articles: snapshot.data ! );  
        }
        else if(snapshot.hasError){
          return SliverToBoxAdapter(child: 
          Center(child: Text("oops , Was an error ,try later")),);
        }
        else {
          return SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator(),),
          );
        }
      } );
  }
}
