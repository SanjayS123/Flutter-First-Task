import 'package:categoryapi/providers/listcategory_provider.dart';
import 'package:flutter/material.dart';
import 'package:categoryapi/category/screens/createcategory.dart';
import 'package:categoryapi/category/screens/detailscategory.dart';
import 'package:provider/provider.dart';
import 'package:categoryapi/constants/api_constants.dart';

class ListCategoryPage extends StatefulWidget {
  const ListCategoryPage({super.key});

  @override
  State<ListCategoryPage> createState() => _ListCategoryPageState();
}

class _ListCategoryPageState extends State<ListCategoryPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      //Call API once page loads
      context.read<ListCategoryProvider>().getCategories();
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        context.read<ListCategoryProvider>().getCategories();
      }
    });
  }

  final TextEditingController searchcontroller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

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
      body: Container(
        color: const Color(0xFFFAFAF9),
        child: Column(
          children: [
            Container(
              height: 45,
              decoration: BoxDecoration(color: Color(0xFF009DCD)),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 30),
                child: TextField(
                  controller: searchcontroller,
                  textAlignVertical: TextAlignVertical
                      .center, //align hinttext vertically center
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
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 0, 0),
                child: Text(
                  "Product Categories",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
            Expanded(
              child: Consumer<ListCategoryProvider>(
                builder: (context, provider, _) {
                  // 🔄 Loading
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // ❌ Error
                  if (provider.error != null) {
                    return Center(
                      child: Text(
                        provider.error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  // 📭 Empty State
                  if (provider.categories.isEmpty) {
                    return const Center(child: Text('No categories found'));
                  }
                  return ListView.builder(
                    //physics: ScrollPhysics(parent: null),
                    //shrinkWrap: true,
                    controller: _scrollController,
                    itemCount:
                        provider.categories.length + (provider.hasMore ? 1 : 0),
                    itemBuilder: (BuildContext context, int index) {
                      if (index < provider.categories.length) {
                        final category = provider.categories[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailsCategoryPage(
                                    categoryId: category.categoryId!,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              color: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                        ApiConstants.imageUrl +
                                            (category.categoryImageUrl ?? ""),
                                        height: 40,
                                        width: 40,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Image.network(
                                            'https://cdn-icons-png.flaticon.com/512/149/149071.png',
                                            height: 40,
                                            width: 40,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            category.categoryName ?? "",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            category.categoryDescription ?? "",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: category.isActive!
                                            ? const Color(0xFFF4FFF1)
                                            : const Color(0xFFFEF3F4),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: category.isActive!
                                              ? const Color(0xFFD7F2CD)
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
                                              ? const Color(0xFF1FA155)
                                              : const Color(0xFFE8572A),
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                      return Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        height: 35,
        child: FloatingActionButton.extended(
          backgroundColor: Color(0xFF009DCD),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CreateCategoryPage()),
            );
            if (result == true) {
              context.read<ListCategoryProvider>().getCategories();
            }
          },
          icon: Icon(Icons.add, color: Colors.white),
          label: Text("Add Category", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
