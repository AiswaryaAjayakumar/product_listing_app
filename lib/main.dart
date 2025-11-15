import 'package:flutter/material.dart';
import 'package:product_listing_app/view/product_screen/product_screen.dart';
import 'package:product_listing_app/view/splash_screen/splash_screen.dart';

void main() {
  runApp(ProductListingAp());
}

class ProductListingAp extends StatelessWidget {
  const ProductListingAp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
