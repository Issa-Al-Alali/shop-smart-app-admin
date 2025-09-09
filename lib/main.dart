import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:shopsmart_admin_ar/screens/dashboard_screen.dart';
import 'consts/theme_data.dart';
import 'providers/product_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/edit_upload_product_form.dart';
import 'screens/inner_screens/orders/orders_screen.dart';
import 'screens/search_screen.dart';

void main() async{
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // final themeProvider = Provider.of<ThemeProvider>(context);

    return FutureBuilder(
      future: Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: dotenv.env['API_KEY'] ?? '',
              appId: dotenv.env['APP_ID'] ?? '',
              messagingSenderId: dotenv.env['MESSAGING_SENDER_ID'] ?? '',
              projectId: dotenv.env['PROJECT_ID'] ?? ''
          )
      ),
      builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting){
          const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),),
          );
        }
        if(snapshot.hasError){
          return MaterialApp(
            home: Scaffold(
              body: Center(child: SelectableText(
                  "An error occurred ${snapshot.error}"
              ),),
            ),
          );
        }
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => ThemeProvider(),
            ),
            ChangeNotifierProvider(
              create: (_) => ProductProvider(),
            ),
          ],
          child: Consumer<ThemeProvider>(builder: (
            context,
            themeProvider,
            child,
          ) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Shop Smart ADMIN AR',
              theme: Styles.themeData(
                  isDarkTheme: themeProvider.getIsDarkTheme, context: context),
              home: const DashboardScreen(),
              routes: {
                OrdersScreenFree.routeName: (context) => const OrdersScreenFree(),
                SearchScreen.routeName: (context) => const SearchScreen(),
                EditOrUploadProductScreen.routeName: (context) =>
                    const EditOrUploadProductScreen(),
              },
            );
          }),
        );
      }
    );
  }
}
