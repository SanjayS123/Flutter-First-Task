class ProductList {
  int? productId;
  String? productName;
  double? price;
  String? categoryName;

  ProductList(
      {this.productId, this.productName, this.price, this.categoryName});

  ProductList.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    productName = json['productName'];
    price = json['price'];
    categoryName = json['categoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productId'] = this.productId;
    data['productName'] = this.productName;
    data['price'] = this.price;
    data['categoryName'] = this.categoryName;
    return data;
  }
}