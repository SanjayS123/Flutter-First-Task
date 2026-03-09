import 'package:categoryapi/category/screens/editcategory.dart';
import 'package:categoryapi/providers/detailcategory_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailsCategoryPage extends StatefulWidget {
  final int categoryId;
  const DetailsCategoryPage({super.key, required this.categoryId});

  @override
  State<DetailsCategoryPage> createState() => _DetailsCategoryPageState();
}

class _DetailsCategoryPageState extends State<DetailsCategoryPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<DetailCategoryProvider>().fetchCategoryById(
        widget.categoryId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DetailCategoryProvider>();

    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (provider.errorMessage != null) {
      return Scaffold(body: Center(child: Text(provider.errorMessage!)));
    }
    final category = provider.category;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF009DCD),
        title: const Text(
          "Product Management",
          style: TextStyle(
            fontFamily: 'semibold',
            fontSize: 17,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 16),
        ),
      ),
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFDDDDDD))),
            ),
            padding: const EdgeInsets.fromLTRB(15, 10, 15, 5),
            child: Row(
              children: [
                Text(
                  category?.categoryName ?? "",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditCategoryPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit_square, size: 20),
                  label: const Text("Edit"),
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFECF0FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                  padding: const EdgeInsets.all(8),
                  constraints: const BoxConstraints(
                    minWidth: 30,
                    minHeight: 30,
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFFEF3F4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 10, 15),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text(
                    "Category ID:",
                    style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    category?.categoryId?.toString() ?? "",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Status",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                          SizedBox(height: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: category!.isActive!
                                  ? const Color(0xFFF4FFF1)
                                  : const Color(0xFFFEF3F4),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: category.isActive!
                                    ? Color(0xFFD7F2CD)
                                    : const Color(0xFFF5B5B8),
                                width: 2,
                              ),
                            ),
                            child: Text(
                              category.isActive!
                                  ? "Active"
                                  : "Inactive", //"\₹ ${product.price ?? 0}",
                              style: TextStyle(
                                color: category.isActive!
                                    ? Color(0xFF1FA155)
                                    : const Color(0xFFE8572A),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 100),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Created On",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            category.formattedCreatedDate,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  const Text(
                    "Description :",
                    style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    category.categoryDescription ?? "",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
