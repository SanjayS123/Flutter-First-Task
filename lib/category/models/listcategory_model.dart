class CategoryList {
  int? categoryId;
  String? categoryName;
  String? categoryDescription;
  bool? isActive;
  String? categoryImageUrl;

  CategoryList({
    this.categoryId,
    this.categoryName,
    this.categoryDescription,
    this.isActive,
    this.categoryImageUrl,
  });

  CategoryList.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    categoryName = json['categoryName'];
    categoryDescription = json['categoryDescription'];
    isActive = json['isActive'];
    categoryImageUrl = json['categoryImageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryId'] = this.categoryId;
    data['categoryName'] = this.categoryName;
    data['categoryDescription'] = this.categoryDescription;
    data['isActive'] = this.isActive;
    data['categoryImageUrl'] = this.categoryImageUrl;
    return data;
  }

  bool get isCategoryActive => isActive ?? true;
  //it show all true active status
}
