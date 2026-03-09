class EditCategoryModel {
  String? categoryName;
  String? categoryDescription;
  bool? isActive;
  String? categoryImageUrl;

  EditCategoryModel({
    this.categoryName,
    this.categoryDescription,
    this.isActive,
    this.categoryImageUrl,
  });

  EditCategoryModel.fromJson(Map<String, dynamic> json) {
    categoryName = json['categoryName'];
    categoryDescription = json['categoryDescription'];
    isActive = json['isActive'];
    categoryImageUrl = json['categoryImageUrl'];
  }

Map<String, dynamic> toJson(){
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['categoryName'] = this.categoryName;
  data['categoryDescription'] = this.categoryDescription;
  data['isActive'] = this.isActive;
  data['categoryImageUrl'] = this.categoryImageUrl;
  return data;
}

}
