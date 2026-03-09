//import 'package:categoryapi/category/screens/createcategory.dart';
//import 'package:categoryapi/category/screens/editcategory.dart';
//import 'package:categoryapi/category/screens/listcategory.dart';

//import 'package:categoryapi/category/models/listcategory_model.dart';
//import 'package:categoryapi/category/screens/detailscategory.dart';
import 'package:categoryapi/category/screens/listcategory.dart';
//import 'package:categoryapi/login/screens/loginpage.dart';
import 'package:categoryapi/createproduct.dart';
import 'package:categoryapi/detailsproduct.dart';
//import 'package:categoryapi/login/screens/splash_screen.dart';
import 'package:categoryapi/providers/detailcategory_provider.dart';
//import 'package:categoryapi/models/category_model.dart';
//import 'package:categoryapi/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:categoryapi/models/productlist_model.dart';
import 'package:categoryapi/services/productlist_service.dart';
import 'package:provider/provider.dart';
import 'package:categoryapi/providers/image_provider.dart';
import 'package:categoryapi/providers/form_provider.dart';
import 'package:categoryapi/providers/listcategory_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CategoryImageProvider()),
        ChangeNotifierProvider(create: (_) => CategoryFormProvider()),
        ChangeNotifierProvider(create: (_) => ListCategoryProvider()),
        ChangeNotifierProvider(create: (_) => DetailCategoryProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ListCategoryPage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //late Future<List<ProductList>> productListFuture;
  List<ProductList> allProducts = [];
  List<ProductList> filteredProducts = [];
  bool isLoading = true;

  final TextEditingController searchcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  void loadProducts() async {
    /*final data = await Productservice.fetchProductLists();
    setState(() {
      allProducts = data;
      filteredProducts = data;
      isLoading = false;
    });*/

    try {
      final data = await Productservice.fetchProductLists();
      setState(() {
        allProducts = data;
        filteredProducts = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      debugPrint("Error loading products: $e");
    }
  }

  void searchProducts(String query) {
    final q = query.toLowerCase().trim();
    /*if (q.isEmpty) {
      setState(() {
        filteredProducts = allProducts;
      });
    } else {
      setState(() {
        filteredProducts = allProducts
            .where(
              (product) =>
                  product.productName!.toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  product.categoryName!.toLowerCase().contains(
                    query.toLowerCase(),
                  ),
            )
            .toList();
      });
    }*/

    setState(() {
      if (q.isEmpty) {
        filteredProducts = allProducts;
      } else {
        filteredProducts = allProducts.where((product) {
          final name = product.productName?.toLowerCase() ?? "";
          final category = product.categoryName?.toLowerCase() ?? "";

          final nameWords = name.split(" ");
          final categoryWords = category.split(" ");

          return name.contains(q) ||
              category.contains(q) ||
              nameWords.any((word) => word.startsWith(q)) ||
              categoryWords.any((word) => word.startsWith(q));
        }).toList();
      }
    });
  }

  Widget highlightText(
    String text,
    String query, {

    TextStyle? normalStyle,
    TextStyle? highlightStyle,
  }) {
    if (query.isEmpty) {
      return Text(text, style: normalStyle ?? TextStyle(color: Colors.black));
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();

    if (!lowerText.contains(lowerQuery)) {
      return Text(
        text,
        style: normalStyle ?? const TextStyle(color: Colors.black),
      );
    }

    final start = lowerText.indexOf(lowerQuery);
    final end = start + lowerQuery.length;
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: text.substring(0, start),
            style: normalStyle ?? const TextStyle(color: Colors.black),
          ),
          TextSpan(
            text: text.substring(start, end),
            style:
                highlightStyle ??
                const TextStyle(
                  color: Color(0xFF009DCD),
                  fontWeight: FontWeight.bold,
                ),
          ),
          TextSpan(
            text: text.substring(end),
            style: normalStyle ?? const TextStyle(color: Colors.black),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF009DCD),
        title: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 23,
                  backgroundImage: NetworkImage(
                    'https://static.vecteezy.com/system/resources/thumbnails/054/654/909/small/a-professional-young-man-with-neatly-styled-hair-wearing-a-light-blue-shirt-standing-with-arms-crossed-and-smiling-warmly-isolated-on-transparent-background-png.png',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good Morning !",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "Arun Kumar,",
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                          SizedBox(width: 10),
                          Icon(
                            Icons.waving_hand,
                            color: Colors.amberAccent,
                            size: 17,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Icon(Icons.notifications, color: Colors.white),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 45,
            decoration: BoxDecoration(color: Color(0xFF009DCD)),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 30),
              child: TextField(
                controller: searchcontroller,
                onChanged: searchProducts,
                textAlignVertical:
                    TextAlignVertical.center, //align hinttext vertically center
                decoration: InputDecoration(
                  hintText: 'Search...',
                  isDense: true, //align hinttext vertically center
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 4,
                  ), //align hinttext vertically center
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF009DCD),
                    size: 25,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : filteredProducts.isEmpty
                ? Center(child: Text("No products found"))
                //FutureBuilder<List<ProductList>>(
                //future: productListFuture,
                // builder: (context, snapshot) {
                /*// Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Error
                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                // Empty list
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("No products found"));
                }

                final productList = snapshot.data!;*/
                //return
                : ListView.builder(
                    //physics: ScrollPhysics(parent: null),
                    //shrinkWrap: true,
                    itemCount: filteredProducts.length,
                    itemBuilder: (BuildContext context, int index) {
                      final product = filteredProducts[index];
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 30, 10),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Detailspage(productId: product.productId!),
                              ),
                            ).then((result) {
                              if (result == true) {
                                loadProducts();
                              }
                            });
                          },
                          child: Container(
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    'https://www.daily.co/blog/content/images/2023/07/Flutter-feature.png',
                                    height: 60,
                                    width: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    highlightText(
                                      product.productName ?? "",
                                      //style: TextStyle(fontWeight: FontWeight.bold),
                                      searchcontroller.text,
                                      normalStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        //fontSize: 16,
                                        color: Colors.black,
                                      ),
                                      highlightStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        //fontSize: 16,
                                        color: Color(0xFF009DCD),
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    highlightText(
                                      product.categoryName ?? "",
                                      //style: TextStyle(color: Colors.grey),
                                      searchcontroller.text,
                                      normalStyle: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                      highlightStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Color(0xFF009DCD),
                                      ),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                Text(
                                  "\₹ ${product.price ?? 0}",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
            // },
            //),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        height: 35,
        child: FloatingActionButton.extended(
          backgroundColor: Color(0xFF009DCD),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Createpage()),
            ).then((result) {
              if (result == true) {
                loadProducts();
              }
            });
          },
          icon: Icon(Icons.add, color: Colors.white),
          label: Text("Add Product", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
