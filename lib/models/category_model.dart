class Category {
  Category({
    required this.triviaCategories,
  });

  final List<TriviaCategory> triviaCategories;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      triviaCategories: json["trivia_categories"] == null
          ? []
          : List<TriviaCategory>.from(json["trivia_categories"]!
              .map((x) => TriviaCategory.fromJson(x))),
    );
  }
}

class TriviaCategory {
  TriviaCategory({
    required this.id,
    required this.name,
  });

  final int? id;
  final String? name;

  factory TriviaCategory.fromJson(Map<String, dynamic> json) {
    return TriviaCategory(
      id: json["id"],
      name: json["name"],
    );
  }
}
