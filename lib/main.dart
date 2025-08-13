import 'package:flutter/material.dart';
// import 'package:curved navogation bar/curved_navigation_bar.dart';
// import 'package:badges/badges.dart';
//  as badges;
//  import 'package:flutter_rating_bar/flutter_rating_bar.dart';
//  import 'package:clippy_flutter/clippy_flutter.dart';
 import 'login_page.dart';
 import 'home_page.dart';
//  import 'chat_list_page.dart';
//  import 'chat_detail_page.dart';
//  import 'product_detail_page.dart';
//  import 'cart_page.dart';

 void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({
  super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange, // Warna utama oranye
        fontFamily: 'Plus Jakarta Sans',
        appBarTheme: const AppBarTheme (
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(
            color: Colors.black,
          ),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        )
      ),

      home: const LoginPage(),
      routes: {
        '/home': (context) => const HomePage(),
      //   '/profile': (context) => const ProfilePage(),
      //   '/chatList': (context) => const ChatListPage(),
      //   '/chatDetail': (context) => const ChatDetailPage(),
      //   '/productDetail': (context) {
      //     final args =
      //     ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
      //     return ProductDetailPage(product: args['product']);
      //   }
    }
      );
  }
}