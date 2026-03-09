class EditProduct {
  String? productName;
  int? categoryId;
  String? productDescription;
  double? price;

  EditProduct({
    this.productName,
    this.categoryId,
    this.productDescription,
    this.price,
  });

  EditProduct.fromJson(Map<String, dynamic> json) {
    productName = json['productName'];
    categoryId = json['categoryId'];
    productDescription = json['productDescription'];
    price = json['price'];
  }

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productName'] = this.productName;
    data['categoryId'] = this.categoryId;
    data['productDescription'] = this.productDescription;
    data['price'] = this.price;
    return data;
  }
}
