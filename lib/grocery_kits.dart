// grocery_kits.dart
// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'package:flutter/material.dart';

/// This file provides a Grocery module as a SCREEN (not a standalone app).
/// It exposes `GroceryKitsPage` which you can open from main.dart:
/// Navigator.push(context, MaterialPageRoute(builder: (_) => GroceryKitsPage()));

/* ---------------------------
   Models
   --------------------------- */

class GroceryItem {
  final String id;
  final String name;
  final double price;
  final String category;
  final String imageUrl;
  bool inStock;
  int qty;

  GroceryItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.imageUrl = '',
    this.inStock = true,
    this.qty = 1,
  });

  GroceryItem copyWith({
    int? qty,
    bool? inStock,
  }) {
    return GroceryItem(
      id: id,
      name: name,
      price: price,
      category: category,
      imageUrl: imageUrl,
      inStock: inStock ?? this.inStock,
      qty: qty ?? this.qty,
    );
  }
}

class CartItem {
  final String id;
  final GroceryItem item;
  int qty;

  CartItem({required this.id, required this.item, this.qty = 1});

  double get total => item.price * qty;
}

/* ---------------------------
   Simple In-Memory Cart
   --------------------------- */

class GroceryCart extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  int get totalCount => _items.values.fold(0, (s, e) => s + e.qty);

  double get subtotal =>
      _items.values.fold(0.0, (s, e) => s + e.item.price * e.qty);

  double get deliveryFee => subtotal > 499 ? 0 : 40;

  double totalWithDelivery() => subtotal + deliveryFee;

  CartItem? getItem(String id) => _items[id];

  int getItemQuantity(String id) => _items.containsKey(id) ? _items[id]!.qty : 0;

  void addItem(GroceryItem item, {int qty = 1}) {
    if (_items.containsKey(item.id)) {
      _items[item.id]!.qty += qty;
    } else {
      _items[item.id] = CartItem(id: item.id, item: item.copyWith(), qty: qty);
    }
    notifyListeners();
  }

  void updateQty(String id, int newQty) {
    if (!_items.containsKey(id)) return;
    if (newQty <= 0) {
      _items.remove(id);
    } else {
      _items[id]!.qty = newQty;
    }
    notifyListeners();
  }

  void removeItem(String id) {
    _items.remove(id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/* ---------------------------
   Sample Data (with image URLs) - ALL PRODUCTS RESTORED
   --------------------------- */

final Map<String, List<GroceryItem>> sampleCatalog = {
  'Fruits': [
    GroceryItem(
        id: 'f1',
        name: 'Apple',
        price: 40.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f2',
        name: 'Banana',
        price: 8.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f3',
        name: 'Orange',
        price: 30.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1547514701-42782101795e?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f4',
        name: 'Grapes',
        price: 120.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1601648764653-c74e0075c8e1?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f5',
        name: 'Mango',
        price: 150.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1553279768-865429fa0078?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f6',
        name: 'Watermelon',
        price: 80.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1563114773-8429e95f4c23?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f7',
        name: 'Pomegranate',
        price: 180.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1541344999737-3c2d7e4f1c8a?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f8',
        name: 'Strawberry',
        price: 200.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1601004890684-d8cbf643f5f2?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f9',
        name: 'Pineapple',
        price: 70.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1589820296156-2454bb8a6ad1?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'f10',
        name: 'Kiwi',
        price: 60.0,
        category: 'Fruits',
        imageUrl: 'https://images.unsplash.com/photo-1558195955-c4751542e89b?w=400&h=300&fit=crop'),
  ],
  'Vegetables': [
    GroceryItem(
        id: 'v1',
        name: 'Tomato',
        price: 20.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v2',
        name: 'Onion',
        price: 25.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1587049633312-d628ae50a8ae?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v3',
        name: 'Potato',
        price: 18.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v4',
        name: 'Carrot',
        price: 50.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1598170845058-78131a90f4bf?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v5',
        name: 'Broccoli',
        price: 90.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1459411621453-7b03977f4d0d?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v6',
        name: 'Spinach',
        price: 40.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v7',
        name: 'Capsicum',
        price: 65.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v8',
        name: 'Cauliflower',
        price: 55.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1592417817098-8fd3d9eb14a5?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v9',
        name: 'Beetroot',
        price: 45.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1592417817098-8fd3d9eb14a5?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'v10',
        name: 'Cabbage',
        price: 35.0,
        category: 'Vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=400&h=300&fit=crop'),
  ],
  'Rice & Grains': [
    GroceryItem(
        id: 'r1',
        name: 'Basmati Rice 1kg',
        price: 120.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r2',
        name: 'Wheat Flour 1kg',
        price: 40.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r3',
        name: 'Poha 500g',
        price: 30.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r4',
        name: 'Brown Rice 1kg',
        price: 150.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r5',
        name: 'Quinoa 500g',
        price: 200.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1596560548464-f010549b84d7?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r6',
        name: 'Oats 500g',
        price: 90.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r7',
        name: 'Corn Flakes 500g',
        price: 110.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r8',
        name: 'Semolina 1kg',
        price: 60.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1596560548464-f010549b84d7?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r9',
        name: 'Barley 500g',
        price: 85.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'r10',
        name: 'Millet 500g',
        price: 75.0,
        category: 'Rice & Grains',
        imageUrl: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400&h=300&fit=crop'),
  ],
  'Oil & Masala': [
    GroceryItem(
        id: 'o1',
        name: 'Sunflower Oil 1L',
        price: 160.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1533735380053-cc8c3c3b0c4d?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm1',
        name: 'Turmeric 100g',
        price: 30.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm2',
        name: 'Chilli Powder 100g',
        price: 35.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm3',
        name: 'Cumin Seeds 100g',
        price: 40.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm4',
        name: 'Coriander Powder 100g',
        price: 25.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm5',
        name: 'Garam Masala 100g',
        price: 50.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm6',
        name: 'Mustard Seeds 100g',
        price: 20.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm7',
        name: 'Coconut Oil 500ml',
        price: 180.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1533735380053-cc8c3c3b0c4d?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'm8',
        name: 'Ginger Garlic Paste 200g',
        price: 45.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'o2',
        name: 'Olive Oil 500ml',
        price: 250.0,
        category: 'Oil & Masala',
        imageUrl: 'https://images.unsplash.com/photo-1533735380053-cc8c3c3b0c4d?w=400&h=300&fit=crop'),
  ],
  'Snacks & Beverages': [
    GroceryItem(
        id: 's1',
        name: 'Biscuits Pack',
        price: 20.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'b1',
        name: 'Tea 250g',
        price: 90.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1561047029-3000c68339ca?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'b2',
        name: 'Juice Pack',
        price: 45.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 's2',
        name: 'Potato Chips',
        price: 25.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1566478989037-eec170784d0b?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 's3',
        name: 'Chocolate Bar',
        price: 50.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1541783245831-57d6fb0926d3?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 's4',
        name: 'Cookies 200g',
        price: 65.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 's5',
        name: 'Nuts Mix 250g',
        price: 180.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'b3',
        name: 'Coffee 200g',
        price: 120.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'b4',
        name: 'Soft Drink 2L',
        price: 80.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=400&h=300&fit=crop'),
    GroceryItem(
        id: 'b5',
        name: 'Mineral Water 1L',
        price: 20.0,
        category: 'Snacks & Beverages',
        imageUrl: 'https://images.unsplash.com/photo-1523362628745-0c100150b504?w=400&h=300&fit=crop'),
  ],
};

/* ---------------------------
   Grocery Page exposed as GroceryKitsPage
   --------------------------- */

class GroceryKitsPage extends StatefulWidget {
  final List<Map<String, dynamic>>? cart;
  final void Function(Map<String, dynamic> product)? onAddToCart;
  final void Function(Map<String, dynamic> product)? onBuyNow;

  const GroceryKitsPage({super.key, this.cart, this.onAddToCart, this.onBuyNow});

  @override
  State<GroceryKitsPage> createState() => _GroceryKitsPageState();
}

class _GroceryKitsPageState extends State<GroceryKitsPage> {
  final GroceryCart cart = GroceryCart();
  String? selectedCategory;

  // Search & filtering
  String searchQuery = '';
  double priceMin = 0;
  double priceMax = 500;
  RangeValues selectedPriceRange = const RangeValues(0, 500);
  String sortBy = 'none';
  String appliedCoupon = '';
  double couponDiscountAmount = 0.0;
  
  // Track sidebar state
  bool _isSidebarOpen = false;

  @override
  void initState() {
    super.initState();
    cart.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    cart.dispose();
    super.dispose();
  }

  List<GroceryItem> _allItems() => sampleCatalog.values.expand((e) => e).toList();

  List<GroceryItem> _filteredItemsForCategory(String? category) {
    var list = category == null ? _allItems() : (sampleCatalog[category] ?? []);
    if (searchQuery.isNotEmpty) {
      list = list.where((i) => i.name.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }
    list = list.where((i) => i.price >= selectedPriceRange.start && i.price <= selectedPriceRange.end).toList();
    if (sortBy == 'priceAsc') list.sort((a, b) => a.price.compareTo(b.price));
    if (sortBy == 'priceDesc') list.sort((a, b) => b.price.compareTo(a.price));
    if (sortBy == 'nameAsc') list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  void _clearFilters() {
    setState(() {
      searchQuery = '';
      selectedPriceRange = RangeValues(priceMin, priceMax);
      sortBy = 'none';
      selectedCategory = null;
    });
  }
  
  void _selectCategory(String? category) {
    setState(() {
      selectedCategory = category;
      _isSidebarOpen = false; // Close sidebar after selection
    });
  }

  @override
  Widget build(BuildContext context) {
    final categories = sampleCatalog.keys.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDD0),
      appBar: AppBar(
        title: const Text('Grocery Store'),
        backgroundColor: const Color(0xFFC21807),
        actions: [
          IconButton(
            icon: const Icon(Icons.category),
            onPressed: () {
              setState(() {
                _isSidebarOpen = !_isSidebarOpen;
              });
            },
          ),
          IconButton(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined),
                if (cart.totalCount > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: const Color(0xFFC21807),
                      child: Text(
                        cart.totalCount.toString(),
                        style: const TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => GroceryCartScreen(
                    cart: cart,
                    appliedCoupon: appliedCoupon,
                    couponDiscount: couponDiscountAmount,
                    onBack: () => Navigator.pop(context),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main Content Area (Always Visible)
          Positioned.fill(
            child: Container(
              color: const Color(0xFFFFFDD0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    // Search and Header
                    Row(
                      children: [
                        // Categories button
                        IconButton(
                          icon: const Icon(Icons.category, color: Color(0xFFC21807)),
                          onPressed: () {
                            setState(() {
                              _isSidebarOpen = !_isSidebarOpen;
                            });
                          },
                        ),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search grocery items...',
                              prefixIcon: const Icon(Icons.search, color: Color(0xFFC21807)),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: const BorderSide(color: Color(0xFFC21807)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: const BorderSide(color: Color(0xFFC21807), width: 2),
                              ),
                            ),
                            onChanged: (v) => setState(() => searchQuery = v),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: () => _openKitsSheet(context),
                          icon: const Icon(Icons.local_offer),
                          label: const Text('Grocery Kits'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC21807),
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Title with current category
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedCategory ?? 'All Products',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${_filteredItemsForCategory(selectedCategory).length} items',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Products List (Vertical)
                    Expanded(
                      child: _filteredItemsForCategory(selectedCategory).isEmpty
                          ? const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.search_off, size: 64, color: Colors.grey),
                                  SizedBox(height: 16),
                                  Text('No products found', style: TextStyle(fontSize: 18)),
                                ],
                              ),
                            )
                          : ListView.builder(
                              itemCount: _filteredItemsForCategory(selectedCategory).length,
                              itemBuilder: (_, idx) {
                                final item = _filteredItemsForCategory(selectedCategory)[idx];
                                final cartItem = cart.getItem(item.id);
                                final isInCart = cartItem != null;
                                final cartQuantity = isInCart ? cartItem.qty : 0;
                                
                                return Container(
                                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                                  child: GroceryItemCard(
                                    item: item,
                                    isInCart: isInCart,
                                    cartQuantity: cartQuantity,
                                    onAddToCart: (qty) {
                                      cart.addItem(item, qty: qty);
                                      if (widget.onAddToCart != null) {
                                        widget.onAddToCart!({
                                          'name': item.name,
                                          'price': item.price,
                                          'image': item.imageUrl,
                                          'category': item.category,
                                        });
                                      }
                                      setState(() {});
                                    },
                                    onUpdateCart: (newQty) {
                                      if (newQty <= 0) {
                                        cart.removeItem(item.id);
                                      } else {
                                        cart.updateQty(item.id, newQty);
                                      }
                                      setState(() {});
                                    },
                                    onViewDetails: () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => ProductDetailScreen(item: item, cart: cart),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Sidebar (Slides over content)
          if (_isSidebarOpen)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 280,
                color: Colors.white,
                child: Column(
                  children: [
                    // Header with close button
                    Container(
                      height: kToolbarHeight,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      color: const Color(0xFFC21807),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                _isSidebarOpen = false;
                              });
                            },
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Categories & Filters',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Categories List
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          // All Products
                          ListTile(
                            leading: const Icon(Icons.all_inclusive, color: Color(0xFFC21807)),
                            title: const Text('All Products'),
                            subtitle: Text('${_allItems().length} items'),
                            selected: selectedCategory == null,
                            selectedTileColor: const Color(0xFFC21807).withOpacity(0.1),
                            onTap: () => _selectCategory(null),
                          ),
                          const Divider(height: 1),
                          
                          // Category Items - All 5 categories with their full product counts
                          for (var category in categories)
                            ListTile(
                              leading: Icon(
                                _getCategoryIcon(category),
                                color: const Color(0xFFC21807),
                              ),
                              title: Text(category),
                              subtitle: Text('${sampleCatalog[category]?.length ?? 0} items'),
                              selected: selectedCategory == category,
                              selectedTileColor: const Color(0xFFC21807).withOpacity(0.1),
                              onTap: () => _selectCategory(category),
                            ),
                          
                          const Divider(height: 1),
                          
                          // Grocery Kits
                          ListTile(
                            leading: const Icon(Icons.local_offer, color: Color(0xFFC21807)),
                            title: const Text('Grocery Kits'),
                            onTap: () {
                              setState(() {
                                _isSidebarOpen = false; // Close sidebar
                              });
                              _openKitsSheet(context);
                            },
                          ),
                        ],
                      ),
                    ),
                    
                    // Filters Section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      margin: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Filters',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 12),
                          
                          // Price Range
                          const Text('Price Range:', style: TextStyle(fontSize: 14)),
                          RangeSlider(
                            min: priceMin,
                            max: priceMax,
                            values: selectedPriceRange,
                            divisions: 10,
                            activeColor: const Color(0xFFC21807),
                            labels: RangeLabels(
                              '₹${selectedPriceRange.start.toStringAsFixed(0)}',
                              '₹${selectedPriceRange.end.toStringAsFixed(0)}',
                            ),
                            onChanged: (r) => setState(() => selectedPriceRange = r),
                          ),
                          
                          const SizedBox(height: 12),
                          
                          // Sort By
                          const Text('Sort By:', style: TextStyle(fontSize: 14)),
                          DropdownButton<String>(
                            value: sortBy,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'none', child: Text('None')),
                              DropdownMenuItem(value: 'priceAsc', child: Text('Price: Low → High')),
                              DropdownMenuItem(value: 'priceDesc', child: Text('Price: High → Low')),
                              DropdownMenuItem(value: 'nameAsc', child: Text('Name: A → Z')),
                            ],
                            onChanged: (v) => setState(() => sortBy = v ?? 'none'),
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Clear Filters Button
                          ElevatedButton(
                            onPressed: _clearFilters,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFC21807),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 44),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Clear Filters'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          
          // Overlay when sidebar is open (to close sidebar when tapping outside)
          if (_isSidebarOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isSidebarOpen = false;
                  });
                },
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                ),
              ),
            ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Fruits':
        return Icons.apple;
      case 'Vegetables':
        return Icons.eco;
      case 'Rice & Grains':
        return Icons.grain;
      case 'Oil & Masala':
        return Icons.kitchen;
      case 'Snacks & Beverages':
        return Icons.local_cafe;
      default:
        return Icons.category;
    }
  }

  void _openKitsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => GroceryKitsSheet(
        createKitAndOpen: (sizeLabel, minCount, maxCount) {
          Navigator.of(context).pop();
          final kit = _generateRandomKit(sizeLabel, minCount, maxCount);
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => GroceryKitDetailScreen(
                kitName: sizeLabel,
                kitItems: kit,
                cart: cart,
                availableExtras: _allAvailableExtrasExcluding(kit),
              ),
            ),
          );
        },
      ),
    );
  }

  List<GroceryItem> _generateRandomKit(String label, int minCnt, int maxCnt) {
    final rnd = Random();
    final all = _allItems();
    if (all.isEmpty) return [];
    final count = minCnt + rnd.nextInt(max(1, maxCnt - minCnt + 1));
    final chosen = <GroceryItem>[];
    final ids = <String>{};
    for (int i = 0; i < count && ids.length < all.length; i++) {
      GroceryItem pick;
      int attempts = 0;
      do {
        pick = all[rnd.nextInt(all.length)];
        attempts++;
      } while (ids.contains(pick.id) && attempts < 50);
      if (!ids.contains(pick.id)) {
        ids.add(pick.id);
        chosen.add(pick.copyWith(qty: 1));
      }
    }
    return chosen;
  }

  List<GroceryItem> _allAvailableExtrasExcluding(List<GroceryItem> kit) {
    final kitIds = kit.map((e) => e.id).toSet();
    final all = _allItems().where((i) => !kitIds.contains(i.id)).toList();
    return all;
  }
}

/* ---------------------------
   Grocery Item Card Widget
   --------------------------- */

class GroceryItemCard extends StatefulWidget {
  final GroceryItem item;
  final void Function(int qty) onAddToCart;
  final void Function(int newQty) onUpdateCart;
  final bool isInCart;
  final int cartQuantity;
  final VoidCallback? onViewDetails;

  const GroceryItemCard({
    super.key, 
    required this.item, 
    required this.onAddToCart,
    required this.onUpdateCart,
    required this.isInCart,
    required this.cartQuantity,
    this.onViewDetails
  });

  @override
  State<GroceryItemCard> createState() => _GroceryItemCardState();
}

class _GroceryItemCardState extends State<GroceryItemCard> {
  // Track local quantity for this product card
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    // If item is already in cart, use cart quantity
    if (widget.isInCart) {
      _quantity = widget.cartQuantity;
    }
  }

  @override
  void didUpdateWidget(covariant GroceryItemCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update quantity when cart changes
    if (widget.isInCart && widget.cartQuantity != _quantity) {
      setState(() {
        _quantity = widget.cartQuantity;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: widget.onViewDetails,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: widget.item.imageUrl.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(widget.item.imageUrl),
                          fit: BoxFit.cover,
                        )
                      : null,
                  color: Colors.grey[200],
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.item.category,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '₹${widget.item.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC21807),
                          ),
                        ),
                        if (!widget.item.inStock)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.red[50],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Out of Stock',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.red[800],
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    // Add to Cart or Quantity Controls
                    Row(
                      children: [
                        // If item is NOT in cart, show only Add to Cart button (no quantity selector)
                        if (!widget.isInCart) ...[
                          const Spacer(),
                          // Single Add to Cart Button (no +/- controls)
                          ElevatedButton(
                            onPressed: widget.item.inStock ? () {
                              // Add 1 quantity to cart
                              widget.onAddToCart(1);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Added ${widget.item.name} to cart'),
                                  backgroundColor: const Color(0xFFC21807),
                                ),
                              );
                            } : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFC21807),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Add to Cart'),
                          ),
                        ] else ...[
                          // If item IS in cart, show +/- controls with current quantity
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: const Color(0xFFC21807)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 20, color: Color(0xFFC21807)),
                                  onPressed: () {
                                    if (_quantity > 1) {
                                      setState(() {
                                        _quantity--;
                                      });
                                      widget.onUpdateCart(_quantity);
                                    } else {
                                      // If quantity becomes 0, remove from cart
                                      widget.onUpdateCart(0);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Removed ${widget.item.name} from cart'),
                                          backgroundColor: Colors.grey,
                                        ),
                                      );
                                    }
                                  },
                                ),
                                Container(
                                  width: 30,
                                  alignment: Alignment.center,
                                  child: Text(
                                    _quantity.toString(),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFC21807),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add, size: 20, color: Color(0xFFC21807)),
                                  onPressed: () {
                                    setState(() {
                                      _quantity++;
                                    });
                                    widget.onUpdateCart(_quantity);
                                  },
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          // Remove from Cart button
                          OutlinedButton(
                            onPressed: () {
                              widget.onUpdateCart(0);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Removed ${widget.item.name} from cart'),
                                  backgroundColor: Colors.grey,
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.red),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            ),
                            child: const Text(
                              'Remove',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------------------
   Grocery Kits Bottom Sheet
   --------------------------- */

class GroceryKitsSheet extends StatelessWidget {
  final void Function(String sizeLabel, int minCount, int maxCount) createKitAndOpen;

  const GroceryKitsSheet({super.key, required this.createKitAndOpen});

  @override
  Widget build(BuildContext context) {
    final sizes = [
      {'label': 'Small Kit (1-3 items)', 'min': 1, 'max': 3},
      {'label': 'Medium Kit (3-5 items)', 'min': 3, 'max': 5},
      {'label': 'Large Kit (5-8 items)', 'min': 5, 'max': 8},
      {'label': 'Family Kit (8+ items)', 'min': 8, 'max': 12},
    ];

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Choose a Grocery Kit',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...sizes.map((s) {
              final label = s['label'] as String;
              final min = s['min'] as int;
              final max = s['max'] as int;
              final rndCost = _randomKitCost(min, max);
              return Card(
                child: ListTile(
                  title: Text(label),
                  subtitle: Text('Approx cost: ₹${rndCost.toStringAsFixed(0)}'),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC21807),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Create'),
                    onPressed: () => createKitAndOpen(label, min, max),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  static double _randomKitCost(int minCount, int maxCount) {
    final rnd = Random();
    final cnt = minCount + rnd.nextInt(max(1, maxCount - minCount + 1));
    final base = 40 + rnd.nextInt(160);
    return cnt * base.toDouble();
  }
}

/* ---------------------------
   Product Detail Screen
   --------------------------- */

class ProductDetailScreen extends StatelessWidget {
  final GroceryItem item;
  final GroceryCart cart;

  const ProductDetailScreen({super.key, required this.item, required this.cart});

  @override
  Widget build(BuildContext context) {
    final isInCart = cart.getItem(item.id) != null;
    final cartQuantity = isInCart ? cart.getItemQuantity(item.id) : 0;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        backgroundColor: const Color(0xFFC21807),
      ),
      backgroundColor: const Color(0xFFFFFDD0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Product Image
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                image: item.imageUrl.isNotEmpty
                    ? DecorationImage(
                        image: NetworkImage(item.imageUrl),
                        fit: BoxFit.cover,
                      )
                    : null,
                color: Colors.grey[200],
              ),
            ),
            
            // Product Details
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.category,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        '₹${item.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFC21807),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: item.inStock ? Colors.green[50] : Colors.red[50],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          item.inStock ? 'In Stock' : 'Out of Stock',
                          style: TextStyle(
                            color: item.inStock ? Colors.green[800] : Colors.red[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  const Text(
                    'Product Description',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Fresh and high-quality product sourced directly from trusted suppliers. '
                    'Perfect for your daily cooking needs.',
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // If item is in cart, show +/- controls, else show Add to Cart
                  if (isInCart)
                    // +/- Controls for items already in cart
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFC21807)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 24, color: Color(0xFFC21807)),
                                onPressed: () {
                                  final newQty = cartQuantity - 1;
                                  if (newQty <= 0) {
                                    cart.removeItem(item.id);
                                  } else {
                                    cart.updateQty(item.id, newQty);
                                  }
                                  Navigator.pop(context);
                                },
                              ),
                              Text(
                                cartQuantity.toString(),
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 24, color: Color(0xFFC21807)),
                                onPressed: () {
                                  cart.updateQty(item.id, cartQuantity + 1);
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        OutlinedButton(
                          onPressed: () {
                            cart.removeItem(item.id);
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                          ),
                          child: const Text(
                            'Remove',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    )
                  else
                    // Add to Cart Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: item.inStock ? () {
                          cart.addItem(item, qty: 1);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Added ${item.name} to cart'),
                              backgroundColor: const Color(0xFFC21807),
                            ),
                          );
                          Navigator.pop(context);
                        } : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC21807),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Add to Cart',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
  }
}

/* ---------------------------
   Grocery Cart Screen
   --------------------------- */

class GroceryCartScreen extends StatefulWidget {
  final GroceryCart cart;
  final String appliedCoupon;
  final double couponDiscount;
  final VoidCallback? onBack;

  const GroceryCartScreen({super.key, required this.cart, required this.appliedCoupon, required this.couponDiscount, this.onBack});

  @override
  State<GroceryCartScreen> createState() => _GroceryCartScreenState();
}

class _GroceryCartScreenState extends State<GroceryCartScreen> {
  @override
  void initState() {
    super.initState();
    widget.cart.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    widget.cart.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final items = widget.cart.items;
    final subtotal = widget.cart.subtotal;
    final delivery = widget.cart.deliveryFee;
    final coupon = widget.couponDiscount;
    final total = subtotal + delivery - coupon;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Grocery Cart'),
        backgroundColor: const Color(0xFFC21807),
      ),
      backgroundColor: const Color(0xFFFFFDD0),
      body: items.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (_, idx) {
                      final c = items[idx];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: c.item.imageUrl.isNotEmpty
                              ? Image.network(c.item.imageUrl, fit: BoxFit.cover, width: 56, height: 56)
                              : const Icon(Icons.shopping_basket, size: 40, color: Color(0xFFC21807)),
                          title: Text(c.item.name),
                          subtitle: Text('₹${c.item.price.toStringAsFixed(0)} each'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // - Button
                              IconButton(
                                icon: const Icon(Icons.remove, size: 20, color: Color(0xFFC21807)),
                                onPressed: () {
                                  final newQty = c.qty - 1;
                                  widget.cart.updateQty(c.id, newQty);
                                },
                              ),
                              // Quantity display
                              Container(
                                width: 30,
                                alignment: Alignment.center,
                                child: Text(
                                  '${c.qty}',
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ),
                              // + Button
                              IconButton(
                                icon: const Icon(Icons.add, size: 20, color: Color(0xFFC21807)),
                                onPressed: () => widget.cart.updateQty(c.id, c.qty + 1),
                              ),
                              // Delete button
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.red),
                                onPressed: () => widget.cart.removeItem(c.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                // Summary Section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: Colors.grey)),
                  ),
                  child: Column(
                    children: [
                      _buildSummaryRow('Subtotal', '₹${subtotal.toStringAsFixed(0)}'),
                      _buildSummaryRow('Delivery Fee', delivery == 0 ? 'Free' : '₹${delivery.toStringAsFixed(0)}'),
                      if (widget.appliedCoupon.isNotEmpty)
                        _buildSummaryRow('Coupon (${widget.appliedCoupon})', '-₹${coupon.toStringAsFixed(0)}'),
                      const Divider(),
                      _buildSummaryRow(
                        'Total',
                        '₹${total.toStringAsFixed(0)}',
                        isBold: true,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => OrderSummaryScreen(total: total, cart: widget.cart),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC21807),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Checkout',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}

/* ---------------------------
   Order Summary Screen
   --------------------------- */

class OrderSummaryScreen extends StatelessWidget {
  final double total;
  final GroceryCart cart;

  const OrderSummaryScreen({super.key, required this.total, required this.cart});

  @override
  Widget build(BuildContext context) {
    final items = cart.items;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Summary'),
        backgroundColor: const Color(0xFFC21807),
      ),
      backgroundColor: const Color(0xFFFFFDD0),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  const Text(
                    'Order Items',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...items.map((c) => ListTile(
                    leading: c.item.imageUrl.isNotEmpty
                        ? Image.network(c.item.imageUrl, width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.shopping_basket, color: Color(0xFFC21807)),
                    title: Text(c.item.name),
                    subtitle: Text('Qty: ${c.qty}'),
                    trailing: Text('₹${(c.item.price * c.qty).toStringAsFixed(0)}'),
                  )),
                ],
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  _buildSummaryRow('Grand Total', '₹${total.toStringAsFixed(0)}'),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Confirm Order'),
                            content: Text('Place order for ₹${total.toStringAsFixed(0)}?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Cancel', style: TextStyle(color: Color(0xFFC21807))),
                              ),
                              TextButton(
                                onPressed: () {
                                  cart.clear();
                                  Navigator.of(context).popUntil((route) => route.isFirst);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Order placed successfully!'),
                                      backgroundColor: Color(0xFFC21807),
                                    ),
                                  );
                                },
                                child: const Text('Confirm', style: TextStyle(color: Color(0xFFC21807))),
                              ),
                            ],
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC21807),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Place Order', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC21807))),
      ],
    );
  }
}

/* ---------------------------
   Grocery Kit Detail Screen
   --------------------------- */

class GroceryKitDetailScreen extends StatefulWidget {
  final String kitName;
  final List<GroceryItem> kitItems;
  final GroceryCart cart;
  final List<GroceryItem> availableExtras;

  const GroceryKitDetailScreen({
    super.key,
    required this.kitName,
    required this.kitItems,
    required this.cart,
    required this.availableExtras,
  });

  @override
  State<GroceryKitDetailScreen> createState() => _GroceryKitDetailScreenState();
}

class _GroceryKitDetailScreenState extends State<GroceryKitDetailScreen> {
  late List<GroceryItem> kitItems;

  @override
  void initState() {
    super.initState();
    kitItems = List.from(widget.kitItems);
  }

  @override
  Widget build(BuildContext context) {
    final kitTotal = kitItems.fold<double>(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.kitName),
        backgroundColor: const Color(0xFFC21807),
      ),
      backgroundColor: const Color(0xFFFFFDD0),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                const Text(
                  'Kit Items',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...kitItems.map((item) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: item.imageUrl.isNotEmpty
                        ? Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.shopping_basket, color: Color(0xFFC21807)),
                    title: Text(item.name),
                    subtitle: Text('₹${item.price.toStringAsFixed(0)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                          onPressed: () => setState(() => kitItems.removeWhere((i) => i.id == item.id)),
                        ),
                      ],
                    ),
                  ),
                )),
                if (widget.availableExtras.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text(
                    'Add More Items',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...widget.availableExtras.map((item) => Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: item.imageUrl.isNotEmpty
                          ? Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover)
                          : const Icon(Icons.shopping_basket, color: Color(0xFFC21807)),
                      title: Text(item.name),
                      subtitle: Text('₹${item.price.toStringAsFixed(0)}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline, color: Color(0xFFC21807)),
                            onPressed: () => setState(() => kitItems.add(item)),
                          ),
                        ],
                      ),
                    ),
                  )),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Kit Total:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('₹${kitTotal.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC21807))),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      for (var item in kitItems) {
                        widget.cart.addItem(item, qty: 1);
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added ${kitItems.length} items from kit to cart'),
                          backgroundColor: const Color(0xFFC21807),
                        ),
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC21807),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Add Kit to Cart', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}