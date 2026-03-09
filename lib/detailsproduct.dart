import 'package:categoryapi/editproduct.dart';
import 'package:flutter/material.dart';
import 'models/productdetail_model.dart';
import 'services/productdetail_service.dart';

class Detailspage extends StatefulWidget {
  final int productId;
  const Detailspage({super.key, required this.productId});

  @override
  State<Detailspage> createState() => _DetailspageState();
}

class _DetailspageState extends State<Detailspage> {
  late Future<ProductDetail> productFuture;

  @override
  void initState() {
    super.initState();
    fetchProductDetail();
    //productFuture = ProductdetailService.fetchProductById(widget.productId);->first try
  }

  void fetchProductDetail() async {
    final data = ProductdetailService.fetchProductById(widget.productId);
    setState(() {
      productFuture = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF009DCD),
        title: const Text(
          "Product Managemant",
          style: TextStyle(
            fontFamily: 'semibold',
            fontSize: 17,
            color: Color(0xFFFFFFFF),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_ios, color: Color(0xFFFFFFFF), size: 16),
        ),
      ),
      body: FutureBuilder<ProductDetail>(
        future: productFuture,
        builder: (context, snapshot) {
          //  Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          //  Error
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          //  Success
          final product = snapshot.data!;

          return Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: const Color.fromARGB(255, 221, 221, 221),
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 5),
                  child: Row(
                    children: [
                      Text(
                        product.productName ?? "",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Editproduct(product: product),
                            ),
                          ).then((result) {
                            if (result == true) {
                              fetchProductDetail();
                            }
                          });
                        },
                        icon: Icon(Icons.edit_square, size: 20),
                        label: Text("Edit"),
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0xFFECF0FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.delete, size: 20, color: Colors.red),
                        padding: const EdgeInsets.all(8), // space inside button
                        constraints: const BoxConstraints(
                          minWidth: 30,
                          minHeight: 30,
                        ),
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0XFFFEF3F4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 15, 10, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Product Category :",
                      style: TextStyle(fontSize: 14, color: Color(0XFF4B5563)),
                    ),
                    SizedBox(height: 5),
                    Text(
                      product.categoryName ?? "",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Price",
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0XFF4B5563),
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 236, 255, 230),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Color.fromARGB(255, 175, 215, 160),
                                  width: 2,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "\₹ ${product.price ?? 0}",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "SKU",
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0XFF4B5563),
                              ),
                            ),
                            SizedBox(height: 5),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 225, 226, 244),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Color.fromARGB(255, 160, 179, 215),
                                  width: 2,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  product.sku ?? "",
                                  style: TextStyle(
                                    color: Colors.deepPurple,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Description :",

                      style: TextStyle(fontSize: 14, color: Color(0XFF4B5563)),
                    ),
                    SizedBox(height: 5),
                    Text(
                      product.productDescription ?? "",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
