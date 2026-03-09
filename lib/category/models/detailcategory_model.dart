//import 'dart:io';

class DetailCategoryModel {
  int? categoryId;
  String? categoryName;
  String? categoryDescription;
  String? categoryImageUrl;
  String? createdDate;
  bool? isActive;

  DetailCategoryModel({
    this.categoryId,
    this.categoryName,
    this.categoryDescription,
    this.categoryImageUrl,
    this.createdDate,
    this.isActive,
  });

  DetailCategoryModel.fromJson(Map<String, dynamic> json) {
    categoryId = json['categoryId'];
    categoryName = json['categoryName'];
    categoryDescription = json['categoryDescription'];
    categoryImageUrl = json['categoryImageUrl'];
    createdDate = json['createdDate'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryId'] = this.categoryId;
    data['categoryName'] = this.categoryName;
    data['categoryDescription'] = this.categoryDescription;
    data['categoryImageUrl'] = this.categoryImageUrl;
    data['createdDate'] = this.createdDate;
    data['isActive'] = this.isActive;
    return data;
  }

  String get formattedCreatedDate {
    if (createdDate == null || createdDate!.isEmpty) {
      return "-";
    }

    try {
      final dateTime = DateTime.parse(createdDate!.replaceAll(' ', 'T'));

      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];

      return '${dateTime.day.toString().padLeft(2, '0')} '
          '${months[dateTime.month - 1]} '
          '${dateTime.year}';
    } catch (e) {
      return "-";
    }
  }
}
