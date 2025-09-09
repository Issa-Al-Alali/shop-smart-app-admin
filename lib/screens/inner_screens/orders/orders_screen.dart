import 'package:flutter/material.dart';
import '../../../services/assets_manager.dart'; // Assuming this path is correct
import '../../../widgets/empty_bag.dart'; // Assuming this widget is flexible enough
import '../../../widgets/title_text.dart'; // Ensure TitlesTextWidget is styled
import 'orders_widget.dart'; // The redesigned orders widget

class OrdersScreenFree extends StatefulWidget {
  static const routeName = '/OrderScreen';

  const OrdersScreenFree({Key? key}) : super(key: key);

  @override
  State<OrdersScreenFree> createState() => _OrdersScreenFreeState();
}

class _OrdersScreenFreeState extends State<OrdersScreenFree> {
  // In a real app, this would be driven by data from your backend
  // For this example, we'll keep the state variable as in the original code
  bool isEmptyOrders = false; // Set this based on your actual data source

  // Example list of dummy orders for demonstration
  // In a real app, this would be fetched from your database/provider
  final List<String> _dummyOrderItems = List.generate(10, (index) => "Order Item ${index + 1}");


  @override
  Widget build(BuildContext context) {
    // Determine if the list of orders is empty based on your data source
    // For this example, we use the dummy list
    isEmptyOrders = _dummyOrderItems.isEmpty; // Set isEmptyOrders based on dummy list

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: 'Placed Orders', // Clearer title
          fontSize: 22, // Consistent title size
        ),
        // No leading icon needed, keep AppBar clean
      ),
      body: isEmptyOrders
          ? EmptyBagWidget(
        // Assuming EmptyBagWidget can be styled nicely by the theme
        imagePath: AssetsManager.order, // Your order icon asset
        title: "No orders have been placed yet", // Clear message
        subtitle: "Check back later for new orders.", // Helpful subtitle
        // Consider adding a button here if there's an action to take
      )
          : ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Generous padding
        itemCount: _dummyOrderItems.length, // Use actual data count
        itemBuilder: (ctx, index) {
          // In a real app, you would pass order data here
          // return OrdersWidgetFree(orderItem: _dummyOrderItems[index]); // Example with data
          return const OrdersWidgetFree(); // Using the widget without data for this example
        },
        separatorBuilder: (BuildContext context, int index) {
          // Subtle divider between items
          return Divider(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2), // Themed, subtle color
            height: 24.0, // Space provided by the divider
            thickness: 1.0, // Thin line
          );
        },
      ),
    );
  }
}