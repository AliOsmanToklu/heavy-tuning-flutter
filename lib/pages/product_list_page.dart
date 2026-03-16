import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../widgets/catalog_banner.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';
import 'order_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  static const routeName = '/';

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final ProductRepository _repository = const ProductRepository();
  final TextEditingController _searchController = TextEditingController();

  late final List<Product> _allProducts;
  final Map<int, int> _cartProductQuantities = <int, int>{};
  String _selectedCategory = 'Tum urunler';

  @override
  void initState() {
    super.initState();
    _allProducts = _repository.loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> get _categories {
    final categorySet = _allProducts.map((p) => p.category).toSet().toList()
      ..sort();
    return ['Tum urunler', ...categorySet];
  }

  List<Product> get _filteredProducts {
    final query = _searchController.text.trim().toLowerCase();

    return _allProducts.where((product) {
      final categoryMatch =
          _selectedCategory == 'Tum urunler' || product.category == _selectedCategory;
      final searchMatch =
          query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.brand.toLowerCase().contains(query);
      return categoryMatch && searchMatch;
    }).toList();
  }

  List<Product> get _featuredProducts {
    final sorted = [..._allProducts]..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(5).toList();
  }

  void _goToDetail(Product product) {
    Navigator.pushNamed(
      context,
      ProductDetailPage.routeName,
      arguments: product,
    );
  }

  void _addToCart(Product product) {
    setState(() {
      _cartProductQuantities.update(
        product.id,
        (currentQuantity) => currentQuantity + 1,
        ifAbsent: () => 1,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} sepete eklendi.')),
    );
  }

  int get _totalCartCount {
    return _cartProductQuantities.values.fold<int>(0, (sum, qty) => sum + qty);
  }

  List<CartItem> get _cartItems {
    return _cartProductQuantities.entries
        .map(
          (entry) => CartItem(
            product: _allProducts.firstWhere((product) => product.id == entry.key),
            quantity: entry.value,
          ),
        )
        .toList();
  }

  Future<void> _goToOrderPage() async {
    if (_cartProductQuantities.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Siparis olusturmak icin sepete urun ekleyin.')),
      );
      return;
    }

    final orderCompleted =
        await Navigator.pushNamed(
              context,
              OrderPage.routeName,
              arguments: OrderPageArgs(items: _cartItems),
            )
            as bool?;

    if (orderCompleted == true) {
      setState(() {
        _cartProductQuantities.clear();
      });
    }
  }

  int _crossAxisCountForWidth(double width) {
    if (width >= 1200) {
      return 4;
    }
    if (width >= 800) {
      return 3;
    }
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heavy Tuning Katalog'),
        actions: [
          IconButton(
            onPressed: _goToOrderPage,
            tooltip: 'Siparise Git',
            icon: const Icon(Icons.receipt_long_outlined),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Badge.count(
              count: _totalCartCount,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          CatalogBanner(totalProducts: _allProducts.length),
          _FeaturedProductsSection(
            products: _featuredProducts,
            onTapProduct: _goToDetail,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Parca veya marka ara',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFDEE2E8)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCategory,
                      items: _categories
                          .map(
                            (category) => DropdownMenuItem<String>(
                              value: category,
                              child: Text(category),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _selectedCategory = value;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: products.isEmpty
                ? const Center(child: Text('Bu filtre icin urun bulunamadi.'))
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final crossAxisCount = _crossAxisCountForWidth(constraints.maxWidth);

                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        itemCount: products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          childAspectRatio: 0.68,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return ProductCard(
                            product: product,
                            onTap: () => _goToDetail(product),
                            onAddToCart: () => _addToCart(product),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: _totalCartCount == 0
          ? null
          : FloatingActionButton.extended(
              onPressed: _goToOrderPage,
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Siparis Ver'),
            ),
    );
  }
}

class _FeaturedProductsSection extends StatelessWidget {
  const _FeaturedProductsSection({
    required this.products,
    required this.onTapProduct,
  });

  final List<Product> products;
  final ValueChanged<Product> onTapProduct;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'One Cikan Parcalar',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final product = products[index];
                return InkWell(
                  onTap: () => onTapProduct(product),
                  borderRadius: BorderRadius.circular(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 220,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            product.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const ColoredBox(
                                color: Color(0xFF1F2937),
                                child: Center(
                                  child: Icon(
                                    Icons.image_not_supported_outlined,
                                    color: Colors.white70,
                                  ),
                                ),
                              );
                            },
                          ),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [Color(0xCC000000), Color(0x22000000)],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${product.price.toStringAsFixed(2)} EUR',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
