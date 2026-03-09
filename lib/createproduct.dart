import 'package:categoryapi/models/product_model.dart';
import 'package:categoryapi/services/product_service.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
//import 'package:http/http.dart' as http;
//import 'package:myapp/models/product_model.dart';
import 'package:categoryapi/models/category_model.dart';
import 'package:categoryapi/services/category_service.dart';
import 'package:flutter/services.dart';
//import 'dart:convert';
import 'package:categoryapi/imagepicker/image_picker_services.dart';
import 'dart:io';

class DecimalTextInputFormatter extends TextInputFormatter {
  //this class is for price input field to allow only 2 decimal places
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    if (text.isEmpty) return newValue;

    final valid = RegExp(r'^\d*\.?\d*$');
    if (!valid.hasMatch(text)) {
      return oldValue;
    }

    if (text.split('.').length > 2) {
      return oldValue;
    }

    if (text.contains('.')) {
      final decimalPart = text.split('.')[1];
      if (decimalPart.length > 2) {
        return oldValue;
      }
    }
    return newValue;
  }
}

class Createpage extends StatefulWidget {
  const Createpage({super.key});

  @override
  State<Createpage> createState() => _CreatepageState();
}

class _CreatepageState extends State<Createpage> {
  //File? selectedImage;
  PickedImage? selectedImage;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController NameController = TextEditingController();
  final TextEditingController PriceController = TextEditingController();
  final TextEditingController DescriptonController = TextEditingController();
  //late Future<List<Category>> categoryFuture;

  int? _selectedcategoryid;
  // String? selectedCategory;
  @override
  void dispose() {
    NameController.dispose();
    PriceController.dispose();
    DescriptonController.dispose();
    super.dispose();
  }

  List<Category> categoryList = [];
  Category? selectedCategory;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      final data = await CategoryService.fetchCategories();
      setState(() {
        categoryList = data;
        isLoading = false;
        // print(Category);
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }


  void showAttachmentBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Take Photo"),
              onTap: () async {
                Navigator.pop(context);
                await pickImageFromCamera();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Upload from Gallery"),
              onTap: () async {
                Navigator.pop(context);
                await pickImageFromGallery();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> pickImageFromCamera() async {
    final image = await ImagePickerServices.pickFromCamera();
    if (image != null) {
      setState(() => selectedImage = image);
    }
  }

  Future<void> pickImageFromGallery() async {
    final image = await ImagePickerServices.pickFromGallery();
    if (image != null) {
      setState(() => selectedImage = image);
    }
  }

  Widget buildImagePreview() {
    if (selectedImage == null) return const SizedBox();

    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: kIsWeb
              ? Image.memory(
                  selectedImage!.bytes!,
                  height: 30,
                  width: 30,
                  fit: BoxFit.cover,
                )
              : Image.file(
                  File(selectedImage!.path!),
                  height: 30,
                  width: 30,
                  fit: BoxFit.cover,
                ),
        ),
        const SizedBox(width: 10),
        Text(
          selectedImage!.displayName,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 13),
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.close, size: 18),
          onPressed: () {
            setState(() => selectedImage = null);
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    //print('category list is $categoryList');
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
                  "New Product",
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
                    //height: 290,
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
                                return "Product Name is required";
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
                                return "Please select a category";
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
                                _selectedcategoryid = value?.categoryId;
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
                            inputFormatters: [
                              //FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}$'),),
                              DecimalTextInputFormatter(),
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Price is required";
                              }
                              final price = double.tryParse(value);
                              if (price == null || price <= 0) {
                                return "Please enter a valid price";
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
                        const SizedBox(height: 5),
                        const Text(
                          "Product Details",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Description",
                          style: TextStyle(color: Colors.black, fontSize: 13),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: DescriptonController,
                          minLines: 3,
                          maxLines: null, // auto-expand
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Description is required";
                            }
                            return null;
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 10,
                            ),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Upload Image",
                          style: TextStyle(color: Colors.black, fontSize: 13),
                        ),
                        SizedBox(height: 10),

                        GestureDetector(
                          onTap: showAttachmentBottomSheet,
                          child: Container(
                            height: 40,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.attach_file,
                                  size: 20,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "Add Attachment",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ),

                        if (selectedImage != null) ...[
                          const SizedBox(height: 10),
                          buildImagePreview(),
                        ],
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
                            final product = Product(
                              productName: NameController.text.trim(),
                              categoryId: _selectedcategoryid ?? 0,
                              productDescription: DescriptonController.text
                                  .trim(),
                              price: double.tryParse(PriceController.text) ?? 0,
                            );
                            try {
                              final success =
                                  await Productservice.createProduct(product);
                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Product Saved Successfully"),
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
