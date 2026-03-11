class Category {
  final String id;
  final String title;

  Category({required this.title, required this.id});

  factory Category.fromJson(Map<String, dynamic> json, String id) {
    return Category(title: json['title'], id: id);
  }

  Map<String, dynamic> toJson() => {'id': id, 'title': title};
}
