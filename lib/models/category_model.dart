
class Category {
  int? categoryId;
  String? categoryName;
  String? categoryDescription;

  Category({
    this.categoryId,
    this.categoryName,
    this.categoryDescription,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      categoryId: json['categoryId'],
      categoryName: json['categoryName'],
      categoryDescription: json['categoryDescription'],
    );
  }
}
