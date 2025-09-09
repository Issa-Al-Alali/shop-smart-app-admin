import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import '../../../consts/app_constants.dart'; // Assuming this path is correct
import '../../../widgets/subtitle_text.dart'; // Ensure SubtitleTextWidget is styled
import '../../../widgets/title_text.dart'; // Ensure TitlesTextWidget is styled

// In a real app, this widget would likely take an OrderItemModel or similar data
// class OrdersWidgetFree extends StatelessWidget {
//   const OrdersWidgetFree({super.key, required this.orderItem});
//   final OrderItemModel orderItem; // Example data model
//   ... build method using orderItem ...
// }

class OrdersWidgetFree extends StatefulWidget {
  const OrdersWidgetFree({super.key}); // Keeping constructor as original for this example

  @override
  State<OrdersWidgetFree> createState() => _OrdersWidgetFreeState();
}

class _OrdersWidgetFreeState extends State<OrdersWidgetFree> {
  // bool isLoading = false; // Keep if needed for item-specific loading

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    // --- Placeholder Data ---
    // In a real app, replace these with data from your order item model
    const String dummyImageUrl = AppConstants.productImageUrl; // Use a valid placeholder image
    const String dummyTitle = "Sample Product Title (Ordered)";
    const double dummyPrice = 45.75;
    const int dummyQuantity = 3;
    // -----------------------

    return Card(
      elevation: 4, // Subtle elevation for a layered look
      shadowColor: theme.colorScheme.onSurface.withOpacity(0.1), // Themed shadow
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0), // Rounded corners
      ),
      clipBehavior: Clip.antiAlias, // Ensure content is clipped nicely
      child: Padding(
        padding: const EdgeInsets.all(12.0), // Padding inside the card
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start, // Align content to the top
          children: [
            // --- Product Image ---
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0), // Slightly less rounded image inside card
              child: FancyShimmerImage(
                height: size.width * 0.20, // Adjusted size
                width: size.width * 0.20, // Adjusted size
                imageUrl: dummyImageUrl, // Use placeholder image
                boxFit: BoxFit.cover, // Ensure image covers space
                shimmerBaseColor: theme.colorScheme.surface,
                shimmerHighlightColor: theme.colorScheme.onSurface.withOpacity(0.1),
              ),
            ),
            const SizedBox(width: 16.0), // Space between image and details

            // --- Order Item Details ---
            Expanded( // Allows the column to take remaining space
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start, // Align items to the top
                    children: [
                      // Product Title
                      Flexible(
                        child: TitlesTextWidget(
                          label: dummyTitle, // Use placeholder title
                          maxLines: 2,
                          fontSize: 16, // Adjusted font size
                          color: theme.colorScheme.onSurface, // Themed text color
                        ),
                      ),
                      // Remove/Cancel Item Button (if applicable)
                      // Consider if this action is appropriate for an admin order view
                      // If it is, style it clearly. If not, remove it.
                      // Assuming it's a "cancel item" action for admin:
                      GestureDetector(
                        onTap: () {
                          // TODO: Implement cancel order item logic
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Cancel item tapped')),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error.withOpacity(0.1), // Subtle red background
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.cancel_schedule_send_rounded, // Icon suggesting cancellation/removal
                            color: theme.colorScheme.error, // Error color for cancel
                            size: 20, // Icon size
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0), // Space below title

                  // Price and Quantity
                  Row(
                    children: [
                      SubtitleTextWidget(
                        label: "Price: ",
                        fontSize: 15,
                        fontWeight: FontWeight.w600, // Slightly bolder label
                        color: theme.colorScheme.onSurface.withOpacity(0.8), // Subtle color for label
                      ),
                      Flexible(
                        child: SubtitleTextWidget(
                          label: "\$${dummyPrice.toStringAsFixed(2)}", // Use placeholder price, formatted
                          fontSize: 15,
                          fontWeight: FontWeight.bold, // Bold price
                          color: theme.colorScheme.primary, // Primary color for price
                        ),
                      ),
                      const SizedBox(width: 16.0), // Space between price and quantity

                      SubtitleTextWidget(
                        label: "Qty: ",
                        fontSize: 15,
                        fontWeight: FontWeight.w600, // Slightly bolder label
                        color: theme.colorScheme.onSurface.withOpacity(0.8), // Subtle color for label
                      ),
                      Flexible(
                        child: SubtitleTextWidget(
                          label: dummyQuantity.toString(), // Use placeholder quantity
                          fontSize: 15,
                          fontWeight: FontWeight.bold, // Bold quantity
                          color: theme.colorScheme.onSurface, // Themed color for quantity
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}