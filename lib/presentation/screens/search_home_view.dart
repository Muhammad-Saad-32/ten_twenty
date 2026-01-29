import 'package:flutter/material.dart';
import 'package:ten_twenty/data/models/category_model.dart';
import 'package:ten_twenty/presentation/widgets/category_card.dart';

class SearchHomeView extends StatelessWidget {
  SearchHomeView({super.key});

  final List<SearchCategory> categories = SearchCategory.defaultCategories;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.6,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return CategoryCard(
          title: category.title,
          assetPath: category.assetPath,
        );
      },
    );
  }
}