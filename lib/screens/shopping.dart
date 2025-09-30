import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final List<Map<String, String>> products = [
    {
      'title': 'product_smartphone',
      'image':
          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
    },
    {
      'title': 'product_headphones',
      'image':
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
    },
    {
      'title': 'product_laptop',
      'image':
          'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400',
    },
    {
      'title': 'product_watch',
      'image':
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
    },
    {
      'title': 'product_camera',
      'image':
          'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=400',
    },
    {
      'title': 'product_tablet',
      'image':
          'https://images.unsplash.com/photo-1561154464-82e9adf32764?w=400',
    },
  ];

  final List<Map<String, String>> featuredProducts = [
    {
      'image':
          'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=800',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1560393464-5c69a73c5770?w=800',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800',
    },
  ];

  final List<Map<String, String>> hotOffers = [
    {
      'image':
          'https://images.unsplash.com/photo-1550009158-9ebf69173e03?w=400',
      'description': 'offer_50_off',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1567581935884-3349723552ca?w=400',
      'description': 'offer_buy_2_get_1',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1560393464-5c69a73c5770?w=400',
      'description': 'offer_free_shipping',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400',
      'description': 'offer_70_discount',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?w=400',
      'description': 'offer_new_arrivals',
    },
  ];

  void _addToCart(String productName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('item_added_cart', style: GoogleFonts.suwannaphum()).tr(),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'our_products',
          style: GoogleFonts.suwannaphum(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ).tr(),
        backgroundColor: Colors.blue,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //* Featured Products PageView
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: featuredProducts.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withAlpha((0.3 * 255).round()),
                          spreadRadius: 2,
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        featuredProducts[index]['image']!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.image, size: 80),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            //* Products Grid
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(15),
                            ),
                            child: Image.network(
                              products[index]['image']!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[300],
                                  child: Icon(Icons.image, size: 50),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(
                                products[index]['title']!.tr(),
                                style: GoogleFonts.suwannaphum(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 5),
                              IconButton(
                                icon: Icon(Icons.add_shopping_cart),
                                color: Colors.blue,
                                onPressed: () {
                                  _addToCart(products[index]['title']!);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            //* Hot Offers Section
            Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                'hot_offers',
                style: GoogleFonts.suwannaphum(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ).tr(),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: hotOffers.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(10),
                        ),
                        child: Image.network(
                          hotOffers[index]['image']!,
                          width: 120,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 120,
                              height: 100,
                              color: Colors.grey[300],
                              child: Icon(Icons.image),
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(15),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            hotOffers[index]['description']!.tr(),
                            style: GoogleFonts.suwannaphum(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
