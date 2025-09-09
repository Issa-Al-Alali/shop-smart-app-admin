// DashboardScreen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopsmart_admin_ar/widgets/title_text.dart';
import '../models/dashboard_btn_model.dart';
import '../providers/theme_provider.dart';
import '../widgets/dashboard_btn.dart';

class DashboardScreen extends StatefulWidget {
  static const routeName = '/DashboardScreen';
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const TitlesTextWidget(
          label: "Admin Dashboard",
          fontSize: 24,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.menu, color: colorScheme.onSurface),
          onPressed: () {},
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CircleAvatar(
              backgroundColor: colorScheme.primary.withOpacity(0.1),
              child: IconButton(
                icon: Icon(
                  themeProvider.getIsDarkTheme
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  color: colorScheme.primary,
                ),
                onPressed: () {
                  themeProvider.setDarkTheme(
                    themeValue: !themeProvider.getIsDarkTheme,
                  );
                },
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.2,
          children: List.generate(
            3,
                (index) => DashboardButtonsWidget(
              title: DashboardButtonsModel.dashboardBtnList(context)[index].text,
              icon: DashboardButtonsModel.dashboardBtnList(context)[index].imagePath,
              onPressed: () {
                DashboardButtonsModel.dashboardBtnList(context)[index].onPressed();
              },
            ),
          ),
        ),
      ),
    );
  }
}