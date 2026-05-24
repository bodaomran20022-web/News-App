import 'package:flutter/cupertino.dart';
import 'package:news_app/models/categories_model.dart';
import 'category_card.dart';

class CategoriesListView extends StatelessWidget {
  CategoriesListView({super.key});

  final List<CategoriesModel> categories = [
    CategoriesModel(image: ("assets/sports.jpg"), name: ("Sports")),
    CategoriesModel(image: ("assets/business.jpg"), name: ("business")),
    CategoriesModel(image: ("assets/general.jpg"), name: ("general")),
    CategoriesModel(image: ("assets/health.jpg"), name: ("health")),
    CategoriesModel(image: ("assets/science.jpg"), name: ("science")),
    CategoriesModel(image: ("assets/technology.jpeg"), name: ("technology")),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}
