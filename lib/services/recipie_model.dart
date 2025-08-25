class RecipieModel {
  final String title;
  final String imageUrl;
  final String summary;
  final List<String> ingredients;
  final int readyInMinutes;

  RecipieModel({
    required this.title,
    required this.imageUrl,
    required this.summary,
    required this.ingredients,
    required this.readyInMinutes,
  });
}
