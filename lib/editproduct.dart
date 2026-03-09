import 'package:categoryapi/models/editproduct_model.dart';
import 'package:categoryapi/models/productdetail_model.dart';
import 'package:categoryapi/services/editproduct_service.dart';
import 'package:flutter/material.dart';
import 'package:categoryapi/models/category_model.dart';
import 'package:categoryapi/services/category_service.dart';
import 'package:categoryapi/createproduct.dart';

class Editproduct extends StatefulWidget {
  final ProductDetail product;

  const Editproduct({super.key, required this.product});

  @override
  State<Editproduct> createState() => _EditproductState();
}

final _formKey = GlobalKey<FormState>();

class _EditproductState extends State<Editproduct> {
  @override
  void initState() {
    super.initState();
    loadCategories();
    NameController = TextEditingController(text: widget.product.productName);
    PriceController = TextEditingController(
      text: widget.product.price.toString(),
    );
    //if price == null ->PriceController = TextEditingController(text: widget.product.price?.toString() ?? "");
    DescriptonController = TextEditingController(
      text: widget.product.productDescription,
    );
    selectedCategoryId = widget.product.categoryId;
  }

  late TextEditingController NameController;
  late TextEditingController PriceController;
  late TextEditingController DescriptonController;

  List<Category> categoryList = [];
  Category? selectedCategory;
  int? selectedCategoryId;
  //bool isLoading = true;

  //int? _selectedcategoryid;

  @override
  void dispose() {
    NameController.dispose();
    PriceController.dispose();
    DescriptonController.dispose();
    super.dispose();
  }

  Future<void> loadCategories() async {
    try {
      final data = await CategoryService.fetchCategories();
      setState(() {
        categoryList = data;
        selectedCategory = categoryList.firstWhere(
          (category) => category.categoryId == selectedCategoryId,
          orElse: () => categoryList.first,
        );

        selectedCategoryId = selectedCategory?.categoryId;
        //isLoading = false;
        // print(Category);
      });
    } catch (e) {
      debugPrint(e.toString());
    }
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Edit Product",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(
                  "Enter the details for your new inventory item",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),

                SizedBox(height: 12),

                //box creation
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        spreadRadius: 2,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    height: 330,
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Basic Details",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "Product Name",
                            style: TextStyle(color: Colors.black, fontSize: 13),
                          ),
                          SizedBox(height: 5),
                          TextFormField(
                            controller: NameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter product name';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "e.g.Boat",
                              border: OutlineInputBorder(),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 15,
                                horizontal: 10,
                              ),
                            ),
                          ),

                          SizedBox(height: 15),

                          Text(
                            "Category",
                            style: TextStyle(color: Colors.black, fontSize: 13),
                          ),

                          SizedBox(height: 5),

                          DropdownButtonFormField<Category>(
                            value: selectedCategory,
                            hint: const Text("Select Category"),
                            validator: (value) {
                              if (value == null) {
                                return 'Please select a category';
                              }
                              return null;
                            },
                            items: categoryList.map((category) {
                              return DropdownMenuItem<Category>(
                                value: category,
                                child: Text(category.categoryName ?? ""),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedCategory = value;
                                selectedCategoryId = value?.categoryId;
                              });
                            },
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 10,
                              ),
                            ),
                          ),

                          SizedBox(height: 15),
                          Text(
                            "Price(₹)",
                            style: TextStyle(color: Colors.black, fontSize: 13),
                          ),
                          SizedBox(height: 5),
                          TextFormField(
                            controller: PriceController,
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [DecimalTextInputFormatter()],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter product price';
                              }
                              final price = double.tryParse(value);
                              {
                                if (price == null) {
                                  return 'Please enter a valid number';
                                }
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: "0.00",
                              border: OutlineInputBorder(),
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 15,
                                horizontal: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        spreadRadius: 2,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        Text(
                          "Product Details",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        SizedBox(height: 20),

                        Text(
                          "Description",
                          style: TextStyle(color: Colors.black, fontSize: 13),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: DescriptonController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter product description';
                            }
                            return null;
                          },
                          minLines: 3,
                          maxLines: null,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 10),
                Container(
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (!_formKey.currentState!.validate()) {
                              return;
                            }
                            final editProduct = EditProduct(
                              productName: NameController.text.trim(),
                              categoryId:
                                  selectedCategoryId ??
                                  widget.product.categoryId,
                              productDescription: DescriptonController.text
                                  .trim(),
                              price: double.tryParse(PriceController.text) ?? 0,
                            );
                            try {
                              final success =
                                  await EditproductService.updateProduct(
                                    widget.product.productId!,
                                    editProduct,
                                  );
                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Product Updated Successfully",
                                    ),
                                  ),
                                );
                                Navigator.pop(context, true);
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF009DCD),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            "Save Product",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
