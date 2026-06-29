class RecentRecipe {
  final String id;
  final String title;
  final String image;
  final String user;

  RecentRecipe({
    required this.id,
    required this.title,
    required this.image,
    required this.user,
  });

  factory RecentRecipe.fromMap(Map<String, dynamic> map) {
    return RecentRecipe(
      id: map['id'],
      title: map['title'],
      image: map['image'],
      user: map['user'],
    );
  }
}
