import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/app_theme.dart';
import 'models/product.dart';
import 'pages/product_detail_page.dart';
import 'pages/order_page.dart';
import 'pages/product_list_page.dart';

class HeavyTuningApp extends StatelessWidget {
  const HeavyTuningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Heavy Tuning',
      theme: AppTheme.light(),
      locale: const Locale('tr', 'TR'),
      supportedLocales: const [
        Locale('tr', 'TR'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: ProductListPage.routeName,
      routes: {
        ProductListPage.routeName: (context) => const ProductListPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == ProductDetailPage.routeName) {
          final product = settings.arguments as Product;
          return MaterialPageRoute<void>(
            builder: (_) => ProductDetailPage(product: product),
          );
        }
        if (settings.name == OrderPage.routeName) {
          final args = settings.arguments as OrderPageArgs;
          return MaterialPageRoute<void>(
            builder: (_) => OrderPage(args: args),
          );
        }
        return null;
      },
    );
  }
}
