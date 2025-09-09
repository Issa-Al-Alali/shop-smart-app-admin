import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/product_provider.dart';
import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart'; // Still useful for dynamic height
import 'package:shopsmart_admin_ar/widgets/subtitle_text.dart'; // Ensure SubtitleTextWidget is styled
import '../widgets/product_widget.dart'; // The redesigned product widget
import '../widgets/title_text.dart'; // Ensure TitlesTextWidget is styled

class SearchScreen extends StatefulWidget {
  static const routeName = '/SearchScreen';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchTextController;
  List<ProductModel> productListSearch = []; // State variable for search results

  @override
  void initState() {
    searchTextController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  // Method to perform search
  void _performSearch(ProductProvider productProvider, List<ProductModel> productList) {
    setState(() {
      productListSearch = productProvider.searchQuery(
          searchText: searchTextController.text.trim(), // Trim whitespace
          passedList: productList);
    });
  }

  // Method to clear search
  void _clearSearch() {
    setState(() {
      searchTextController.clear();
      productListSearch.clear(); // Clear search results
      FocusScope.of(context).unfocus(); // Dismiss keyboard
    });
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    // Get passed category if any
    final String? passedCategory =
    ModalRoute.of(context)!.settings.arguments as String?;

    // Determine the list of products to display initially (all or by category)
    // This list will be filtered by the search query.
    final List<ProductModel> initialProductList = passedCategory == null
        ? productProvider.getProducts // All products if no category passed
        : productProvider.findByCategory(ctgName: passedCategory); // Products in the specified category

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // Dismiss keyboard on tap outside
      },
      child: Scaffold(
        appBar: AppBar(
          // Dynamic title based on category or search
          title: TitlesTextWidget(label: passedCategory ?? "Search Products"),
          // No leading logo here, keep AppBar clean
        ),
        body: StreamBuilder<List<ProductModel>>(
          // Stream from provider to get real-time product updates
          stream: productProvider.fetchProductsStream(),
          builder: (context, snapshot) {
            // Handle loading state
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            // Handle error state
            else if (snapshot.hasError) {
              return Center(
                child: TitlesTextWidget(label: "Error: ${snapshot.error.toString()}"),
              );
            }
            // Handle case with no data
            else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: TitlesTextWidget(
                  label: "No Products Found",
                  fontSize: 24, // Adjust font size
                ),
              );
            }

            // Data is available - build the UI
            final List<ProductModel> allProducts = snapshot.data!; // Get all products from stream

            // Filter the list based on the initial category or use all products
            final List<ProductModel> displayedProducts = passedCategory == null
                ? allProducts
                : allProducts.where((product) => product.productCategory == passedCategory).toList();

            // Determine the list to show in the grid: search results if query is not empty, otherwise the displayedProducts list
            final List<ProductModel> currentList = searchTextController.text.isNotEmpty
                ? productListSearch
                : displayedProducts;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0), // Horizontal padding for the body
              child: Column(
                children: [
                  const SizedBox(height: 20.0), // Space above search bar
                  // --- Search Bar ---
                  TextField(
                    controller: searchTextController,
                    decoration: InputDecoration(
                      hintText: passedCategory == null ? "Search all products..." : "Search in ${passedCategory}...", // Dynamic hint text
                      prefixIcon: const Icon(Icons.search_rounded), // Rounded search icon
                      suffixIcon: searchTextController.text.isNotEmpty
                          ? GestureDetector(
                        onTap: _clearSearch, // Use the clear method
                        child: Icon(
                          Icons.clear_rounded, // Rounded clear icon
                          color: Theme.of(context).colorScheme.error, // Use error color for clear icon
                        ),
                      )
                          : null, // No suffix icon if text is empty
                      border: OutlineInputBorder( // Use OutlineInputBorder for a clean border
                        borderRadius: BorderRadius.circular(30.0), // Highly rounded corners
                        borderSide: BorderSide.none, // No explicit border line
                      ),
                      filled: true, // Fill the background
                      fillColor: Theme.of(context).cardColor, // Use card color for search bar background
                      contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0), // Padding inside the text field
                    ),
                    onChanged: (value) {
                      // Optional: Perform search as user types (can be resource intensive)
                      // _performSearch(productProvider, displayedProducts);
                    },
                    onSubmitted: (value) {
                      // Perform search when user submits (e.g., presses Enter)
                      _performSearch(productProvider, displayedProducts);
                    },
                  ),
                  const SizedBox(height: 20.0), // Space below search bar

                  // --- Search Results or Initial List ---
                  if (searchTextController.text.isNotEmpty && productListSearch.isEmpty)
                  // Show "No results found" only when search query is not empty and search results are empty
                    Expanded( // Use Expanded to center the message
                      child: Center(
                        child: TitlesTextWidget(
                          label: "No results found for \"${searchTextController.text}\"", // Include search query in message
                          fontSize: 24,
                        ),
                      ),
                    )
                  else if (currentList.isEmpty && passedCategory != null && searchTextController.text.isEmpty)
                  // Show message if category is selected but no products in that category
                    Expanded(
                      child: Center(
                        child: TitlesTextWidget(
                          label: "No products found in ${passedCategory}",
                          fontSize: 24,
                        ),
                      ),
                    )
                  else
                  // Display the grid of products
                    Expanded(
                      child: DynamicHeightGridView(
                        itemCount: currentList.length,
                        builder: (context, index) {
                          // Pass the product ID to the ProductWidget
                          return ProductWidget(
                            productId: currentList[index].productId,
                          );
                        },
                        crossAxisCount: 2, // 2 columns
                        mainAxisSpacing: 16.0, // Spacing between rows
                        crossAxisSpacing: 16.0, // Spacing between columns
                        // childAspectRatio is handled by DynamicHeightGridView
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}