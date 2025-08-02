import 'package:flutter/material.dart';
import 'package:news_application/models/categorymodel.dart';
import 'package:news_application/compnents/category_card.dart'; 
class CategorylistView extends StatelessWidget {
const CategorylistView({super.key});
 final List<Categorymodel> categories = const [
    Categorymodel(
      image: 'assets/bussniss2.jpg',
      categoryname: 'business',
    ),
    Categorymodel(
      image: 'assets/entertaiment.avif',
      categoryname: 'Entertainment',
    ),
    Categorymodel(
      image: 'assets/health.avif',
      categoryname: 'Health',
    ),
    Categorymodel(
      image: 'assets/science.avif',
      categoryname: 'science',
    ),
    Categorymodel(
      image: 'assets/technology.jpeg',
      categoryname: 'technology',
    ),
    Categorymodel(image: 'assets/football.webp',
     categoryname: 'Sports')
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150, 
      child: ListView.builder(
          itemCount: categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return CategoryCard(
              category: categories[index]
              );
          }),
    );
  }
}
