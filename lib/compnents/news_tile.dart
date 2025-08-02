import 'package:flutter/material.dart';
import 'package:news_application/models/Articles_model.dart';
import 'package:news_application/screens/view_item.dart';

class newstile extends StatelessWidget {
  const newstile({super.key, required this.articleModel});

  final ArticlesModel articleModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) {
          return ViewItem(articleModel: articleModel);
        }));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9),
        child: Column(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(articleModel.image,
                height: 200, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            articleModel.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 20,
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
    );
  }
}
