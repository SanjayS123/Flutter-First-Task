class Product {
  String? productName;
  String? productDescription;
  double? price;
  int? categoryId;

  Product(
      {this.productName, this.productDescription, this.price, this.categoryId});

  Product.fromJson(Map<String, dynamic> json) {
    productName = json['productName'];
    productDescription = json['productDescription'];
    price = json['price'];
    categoryId = json['categoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productName'] = this.productName;
    data['productDescription'] = this.productDescription;
    data['price'] = this.price;
    data['categoryId'] = this.categoryId;
    return data;
  }
}