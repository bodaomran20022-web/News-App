import 'package:flutter/material.dart';
import 'package:news_app/views/category_view.dart';

import '../models/categories_model.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});

  final CategoriesModel category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return CategoryView(category: category.name);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0, left: 8),
        child: Container(
          width: 170,
          height: 100,
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(category.image),
            ),
            borderRadius: BorderRadiusGeometry.circular(16),
            color: Colors.yellow,
          ),
          child: Center(
            child: Text(
              category.name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
