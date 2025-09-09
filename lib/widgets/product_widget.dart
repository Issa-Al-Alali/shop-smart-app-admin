import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopsmart_admin_ar/screens/edit_upload_product_form.dart'; // Ensure this path is correct
import '../providers/product_provider.dart';
import 'subtitle_text.dart'; // Ensure SubtitleTextWidget is styled
import 'title_text.dart'; // Ensure TitlesTextWidget is styled

class ProductWidget extends StatefulWidget {
  const ProductWidget({
    super.key,
    required this.productId,
  });

  final String productId;
  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    // Find the current product by ID from the provider's list
    final getCurrProduct = productProvider.findByProdId(widget.productId);
    Size size = MediaQuery.of(context).size;
    final theme = Theme.of(context); // Get theme for easy access

    // If product is not found (e.g., deleted), return an empty box
    if (getCurrProduct == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(4.0), // Subtle padding around the card
      child: Card(
        elevation: 6, // Increased elevation for a more prominent card
        shadowColor: theme.colorScheme.onSurface.withOpacity(0.15), // Subtle shadow color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0), // Rounded corners for the card
        ),
        clipBehavior: Clip.antiAliasWithSaveLayer, // Ensures content respects rounded corners
        child: InkWell( // Use InkWell for tap feedback
          onTap: () {
            // Navigate to the edit/upload screen when tapped
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => EditOrUploadProductScreen(
                  productModel: getCurrProduct, // Pass the product model for editing
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16.0), // Match InkWell ripple to card shape
          splashColor: theme.colorScheme.secondary.withOpacity(0.1), // Subtle splash color
          highlightColor: theme.colorScheme.secondary.withOpacity(0.05), // Very subtle highlight

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align content to the start
            children: [
              // --- Product Image ---
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)), // Rounded top corners for image
                child: FancyShimmerImage(
                  imageUrl: getCurrProduct.productImage,
                  width: double.infinity, // Image takes full width of the card
                  height: size.height * 0.20, // Slightly reduced height for better balance
                  boxFit: BoxFit.cover, // Ensure image covers the area
                  shimmerBaseColor: theme.colorScheme.surface, // Shimmer color from theme
                  shimmerHighlightColor: theme.colorScheme.onSurface.withOpacity(0.1), // Shimmer highlight color
                ),
              ),
              // --- Product Details ---
              Padding(
                padding: const EdgeInsets.all(12.0), // Padding around text content
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Title
                    TitlesTextWidget(
                      label: getCurrProduct.productTitle,
                      maxLines: 2, // Allow title to wrap
                      fontSize: 16, // Slightly smaller font for title in card
                      color: theme.colorScheme.onSurface, // Text color from theme
                    ),
                    const SizedBox(height: 8.0), // Space between title and price
                    // Product Price
                    SubtitleTextWidget(
                      label: "\$${double.parse(getCurrProduct.productPrice).toStringAsFixed(2)}", // Format price to 2 decimal places
                      fontSize: 18, // Slightly larger font for price
                      fontWeight: FontWeight.bold, // Make price bold
                      color: theme.colorScheme.primary, // Use primary color for price
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}