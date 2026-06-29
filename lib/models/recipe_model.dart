class Recipe {
  String id;
  String title;
  String image;
  String user;
  List<String> categories;

  int likes;
  bool isLiked;
  bool isSaved;
  bool isUserRecipe;

  Recipe({
    required this.id,
    required this.title,
    required this.image,
    required this.user,
    required this.categories,
    required this.likes,
    this.isLiked = false,
    this.isSaved = false,
    this.isUserRecipe = false,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json["id"].toString(),
      title: json["title"] ?? "",
      image: json["image"] ?? "",
      user: json["user"] ?? "",
      categories: List<String>.from(json["categories"] ?? []),
      likes: (json["likes"] ?? 0).toInt(),
      isLiked: json["isLiked"] ?? false,
      isSaved: json["isSaved"] ?? false,
      isUserRecipe: json["isUserRecipe"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "image": image,
      "user": user,
      "categories": categories,
      "likes": likes,
      "isLiked": isLiked,
      "isSaved": isSaved,
      "isUserRecipe": isUserRecipe,
    };
  }
}
