import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import 'client_profile.dart' as cp;

// MODELO PRODUCTO
class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final String description;
  final double rating;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    required this.rating,
    required this.category,
  });
}

class ProductCatalogScreen extends StatefulWidget {
  const ProductCatalogScreen({super.key});

  @override
  State<ProductCatalogScreen> createState() => _ProductCatalogScreenState();
}

class _ProductCatalogScreenState extends State<ProductCatalogScreen> {
  String searchQuery = '';
  String selectedCategory = 'Todos';

  final cartService = CartService.instance;

  final categories = [
    'Todos',
    'Aceites',
    'CBD Orgánico',
    'Cosméticos',
    'Naturales'
  ];

  final List<Product> products = [
    Product(
      id: '1',
      name: 'Aceite de Cáñamo Orgánico',
      price: 28.50,
      image:
          'https://images.unsplash.com/photo-1733324770546-edb9dd4fe556',
      description: 'Aceite de cáñamo 100% orgánico',
      rating: 4.5,
      category: 'Aceites',
    ),
    Product(
      id: '2',
      name: 'Aceite de CBD Orgánico',
      price: 42.00,
      image:
          'https://images.unsplash.com/photo-1571498135501-58d46d846dd8',
      description: 'CBD de alta calidad',
      rating: 5,
      category: 'CBD Orgánico',
    ),
    Product(
      id: '3',
      name: 'Aceite de Coco Extra Virgen',
      price: 18.75,
      image:
          'https://images.unsplash.com/photo-1620333671464-2ca95391f716',
      description: 'Aceite de coco virgen',
      rating: 4.8,
      category: 'Aceites',
    ),
    Product(
      id: '4',
      name: 'Set Aceites Esenciales',
      price: 35.00,
      image:
          'https://images.unsplash.com/photo-1608571424634-58ae03e6edcf',
      description: 'Aceites esenciales naturales',
      rating: 4.7,
      category: 'Naturales',
    ),
    Product(
      id: '5',
      name: 'Crema Facial Orgánica',
      price: 32.50,
      image:
          'https://images.unsplash.com/photo-1639996113206-d9d1817c1aab',
      description: 'Crema hidratante natural',
      rating: 4.9,
      category: 'Cosméticos',
    ),
    Product(
      id: '6',
      name: 'Miel Orgánica Pura',
      price: 15.00,
      image:
          'https://images.unsplash.com/photo-1692797178143-659c48c34135',
      description: 'Miel natural pura',
      rating: 4.6,
      category: 'Naturales',
    ),
  ];

  List<Product> get filteredProducts {
    return products.where((product) {
      final matchesSearch =
          product.name.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCategory =
          selectedCategory == 'Todos' ||
              product.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    cartService.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    cartService.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // APPBAR
      appBar: AppBar(
        title: const Text('BioNatural'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        actions: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/ShoppingCart'),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.shopping_cart_outlined, size: 26),
                  Positioned(
                    right: 0,
                    top: 6,
                    child: Builder(builder: (context) {
                      final count = cartService.totalItems;
                      if (count <= 0) return const SizedBox.shrink();
                      final text = count > 99 ? '99+' : '$count';
                      return Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                        child: Center(
                          child: Text(
                            text,
                            style: const TextStyle(color: Colors.white, fontSize: 9),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BUSCADOR
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Buscar productos...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // CATEGORÍAS
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: categories.map((category) {
                final isSelected = selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: const Color(0xFF10B981),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                    onSelected: (_) {
                      setState(() => selectedCategory = category);
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 12),

          // GRID PRODUCTOS
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredProducts.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return GestureDetector(
                  onTap: () {
                    // TODO: abrir detalle producto
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius:
                                const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              product.image,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 14, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text(
                                    product.rating.toString(),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _formatPrice(product.price),
                                style: const TextStyle(
                                  color: Color(0xFF10B981),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    final p = CartProduct(
                                      id: product.id,
                                      name: product.name,
                                      price: product.price,
                                      image: product.image,
                                    );
                                    final wasNew = !cartService.items.any((item) => item.product.id == product.id);
                                    cartService.addProduct(p);
                                    _showAddToCartNotification(context, product, wasNew);
                                  },
                                  icon: const Icon(Icons.add_shopping_cart),
                                  label: const Text('Agregar'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF10B981),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // Unified client bottom navigation
      bottomNavigationBar: cp.ClientBottomNavigation(
        active: cp.Screen.catalog,
        onNavigate: (screen) {
          if (screen == cp.Screen.catalog) return;
          if (screen == cp.Screen.orderHistory) {
            Navigator.pushReplacementNamed(context, '/OrderHistory');
          } else if (screen == cp.Screen.clientProfile) {
            Navigator.pushReplacementNamed(context, '/ClientProfile');
          } else if (screen == cp.Screen.cart) {
            Navigator.pushReplacementNamed(context, '/ShoppingCart');
          }
        },
      ),
    );
  }

  void _showAddToCartNotification(BuildContext context, Product product, bool wasNew) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Producto agregado al carrito',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
        backgroundColor: const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _formatPrice(double price) {
    final intPrice = price.toInt();
    return '\$ ${intPrice.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (Match m) => '.')}';
  }}