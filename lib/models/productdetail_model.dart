class ProductDetail {
  int? productId;
  String? productName;
  double? price;
  String? productDescription;
  String? sku;
  String? categoryName;
  String? createdDate;

  ProductDetail({
    this.productId,
    this.productName,
    this.price,
    this.productDescription,
    this.sku,
    this.categoryName,
    this.createdDate,
  });

  ProductDetail.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    productName = json['productName'];
    price = json['price'];
    productDescription = json['productDescription'];
    sku = json['sku'];
    categoryName = json['categoryName'];
    createdDate = json['createdDate'];
  }

  int? get categoryId => null;
}
