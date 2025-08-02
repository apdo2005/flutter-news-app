import 'package:flutter/material.dart';
 import 'package:news_application/models/categorymodel.dart';
import 'package:news_application/screens/view_category.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});
  final Categorymodel category; 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){ 
        Navigator.of(context).push(MaterialPageRoute(builder: (context){
          return ViewCategory(
            category: category.categoryname,
          ); 
        }));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 130,
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                image: AssetImage(category.image),
                 fit: BoxFit.cover),
          ),
          child: Center(
            child: Text(
              category.categoryname,
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(255, 255, 254, 253),
                //fontWeight: FontWeight.bold
              ),
            ),
          ),
        ),
      ),
    );
  }
}
