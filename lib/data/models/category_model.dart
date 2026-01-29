import 'package:ten_twenty/core/constants/app_assets.dart';

class SearchCategory {
  final String title;
  final String assetPath;

  SearchCategory({required this.title, required this.assetPath});

  static List<SearchCategory> get defaultCategories => [
    SearchCategory(title: "Comedies", assetPath: AppAssets.holidays), // Using holidays for comedies as per mock
    SearchCategory(title: "Crime", assetPath: AppAssets.crime),
    SearchCategory(title: "Family", assetPath: AppAssets.family),
    SearchCategory(title: "Documentaries", assetPath: AppAssets.documentaries),
    SearchCategory(title: "Dramas", assetPath: AppAssets.dramas),
    SearchCategory(title: "Fantasy", assetPath: AppAssets.fantasy),
    SearchCategory(title: "Holidays", assetPath: AppAssets.holidays),
    SearchCategory(title: "Horror", assetPath: AppAssets.horror),
    SearchCategory(title: "Sci-Fi", assetPath: AppAssets.scifi),
    SearchCategory(title: "Thriller", assetPath: AppAssets.thriller),
  ];
}