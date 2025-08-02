import 'package:flutter/material.dart';
import 'package:news_application/models/Articles_model.dart';

class ViewItem extends StatelessWidget {
  const ViewItem({super.key, required this.articleModel});
  final ArticlesModel articleModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: Center( 
        child: 
        Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 30),
        child: Column(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(articleModel.image,
                height: 300, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            articleModel.title,
            maxLines: 2,
             //overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 30,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
          ),
          const SizedBox(
            height: 2,
          ),
          Text(
            articleModel.subtitle,
            style: TextStyle(color: Colors.grey, fontSize: 13),
          )
        ]),
      ),
      ),
    );
  }
}