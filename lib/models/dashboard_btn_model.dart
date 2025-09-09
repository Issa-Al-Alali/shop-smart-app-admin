import 'package:flutter/material.dart';
import 'package:shopsmart_admin_ar/screens/edit_upload_product_form.dart';
import 'package:shopsmart_admin_ar/screens/inner_screens/orders/orders_screen.dart';
import 'package:shopsmart_admin_ar/screens/search_screen.dart';

import '../services/assets_manager.dart';

class DashboardButtonsModel {
  final String text;
  IconData imagePath;
  final Function onPressed;

  DashboardButtonsModel({
    required this.text,
    required this.imagePath,
    required this.onPressed,
  });

  static List<DashboardButtonsModel> dashboardBtnList(BuildContext context) => [
        DashboardButtonsModel(
          text: "Add a new product",
          imagePath: Icons.cloud_upload_sharp,
          onPressed: () {
            Navigator.pushNamed(
              context,
              EditOrUploadProductScreen.routeName,
            );
          },
        ),
        DashboardButtonsModel(
          text: "inspect all products",
          imagePath: Icons.shopping_cart_outlined,
          onPressed: () {
            Navigator.pushNamed(
              context,
              SearchScreen.routeName,
            );
          },
        ),
        DashboardButtonsModel(
          text: "View Orders",
          imagePath: Icons.phone,
          onPressed: () {
            Navigator.pushNamed(
              context,
              OrdersScreenFree.routeName,
            );
          },
        ),
      ];
}
