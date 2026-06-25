import 'package:ecommerce/app_theme.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/provider/product_provider.dart';
import 'package:ecommerce/utils/app_font_sizes.dart';
import 'package:ecommerce/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
   
    Future.microtask(() {
      final productProvider = Provider.of<ProductProvider>(context, listen: false);
      productProvider.fetchFeaturedProducts();
      productProvider.fetchProducts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

   
    final filteredProducts = _searchQuery.isEmpty
        ? productProvider.products
        : productProvider.products
            .where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () async {
          await productProvider.fetchFeaturedProducts();
          await productProvider.fetchProducts();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  ScreenSize.width * 0.05,
                  ScreenSize.height * 0.06,
                  ScreenSize.width * 0.05,
                  ScreenSize.height * 0.03,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.shopping_bag_rounded,
                            color: AppColors.white,
                            size: ScreenSize.width * 0.06,
                          ),
                        ),
                        SizedBox(width: ScreenSize.width * 0.03),
                        Text(
                          'ShopEase',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: AppFontSize.heading3,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {
                            authProvider.logout();
                            Navigator.pushReplacementNamed(context, '/login');
                          },
                          icon: Icon(Icons.logout, color: AppColors.white, size: ScreenSize.width * 0.06),
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenSize.height * 0.025),

                    Row(
                      children: [
                        CircleAvatar(
                          radius: ScreenSize.width * 0.06,
                          backgroundColor: Colors.white.withOpacity(0.25),
                          child: Text(
                            authProvider.user?.name.isNotEmpty == true
                                ? authProvider.user!.name[0].toUpperCase()
                                : 'U',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: AppFontSize.heading3,
                            ),
                          ),
                        ),
                        SizedBox(width: ScreenSize.width * 0.03),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome back 👋',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontSize: AppFontSize.caption,
                                ),
                              ),
                              Text(
                                authProvider.user?.name ?? 'User',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: AppFontSize.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenSize.height * 0.025),

                
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                        style: TextStyle(fontSize: AppFontSize.bodyMedium),
                        decoration: InputDecoration(
                          hintText: 'Search products...',
                          hintStyle: TextStyle(fontSize: AppFontSize.bodyMedium, color: AppColors.grey),
                          prefixIcon: Icon(Icons.search, color: AppColors.primary),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: Icon(Icons.close, color: AppColors.grey),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                    });
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: ScreenSize.height * 0.016,
                            horizontal: ScreenSize.width * 0.02,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenSize.height * 0.025),

           
              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.05),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Featured Products',
                      style: TextStyle(fontSize: AppFontSize.heading3, fontWeight: FontWeight.bold, color: AppColors.dark),
                    ),
                    Icon(Icons.local_fire_department, color: AppColors.accent),
                  ],
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.015),

              productProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : productProvider.featuredProducts.isEmpty
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.05),
                          child: Text(
                            'No Feature Products available',
                            style: TextStyle(fontSize: AppFontSize.bodySmall, color: AppColors.grey),
                          ),
                        )
                      : SizedBox(
                          height: ScreenSize.height * 0.24,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.05),
                            itemCount: productProvider.featuredProducts.length,
                            itemBuilder: (context, index) {
                              final product = productProvider.featuredProducts[index];
                              return _FeaturedProductCard(product: product);
                            },
                          ),
                        ),

              SizedBox(height: ScreenSize.height * 0.03),

           
              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.05),
                child: Text(
                  'All Products',
                  style: TextStyle(fontSize: AppFontSize.heading3, fontWeight: FontWeight.bold, color: AppColors.dark),
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.015),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.05),
                child: productProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : filteredProducts.isEmpty
                        ? Padding(
                            padding: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.05),
                            child: Center(
                              child: Text(
                                _searchQuery.isEmpty ? 'Products not found' : 'products not found "$_searchQuery"',
                                style: TextStyle(fontSize: AppFontSize.bodyMedium, color: AppColors.grey),
                              ),
                            ),
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredProducts.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.72,
                            ),
                            itemBuilder: (context, index) {
                              final product = filteredProducts[index];
                              return _ProductCard(product: product);
                            },
                          ),
              ),

              SizedBox(height: ScreenSize.height * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}


class _FeaturedProductCard extends StatelessWidget {
  final ProductModel product;

  const _FeaturedProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenSize.width * 0.4,
      margin: EdgeInsets.only(right: ScreenSize.width * 0.03),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: product.imageUrl.isNotEmpty
                    ? Image.network(
                        product.imageUrl,
                        width: double.infinity,
                        height: ScreenSize.height * 0.13,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: ScreenSize.height * 0.13,
                          color: AppColors.background,
                          child: const Icon(Icons.broken_image, size: 30),
                        ),
                      )
                    : Container(
                        height: ScreenSize.height * 0.13,
                        color: AppColors.background,
                        child: const Icon(Icons.image_not_supported, size: 30),
                      ),
              ),
              Positioned(
                top: 6,
                left: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Featured',
                    style: TextStyle(
                      fontSize: AppFontSize.small,
                      fontWeight: FontWeight.bold,
                      color: AppColors.dark,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: AppFontSize.bodyMedium, fontWeight: FontWeight.bold, color: AppColors.dark),
                ),
                SizedBox(height: 2),
                Text(
                  'Rs. ${product.price}',
                  style: TextStyle(fontSize: AppFontSize.bodySmall, color: AppColors.success, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _ProductCard extends StatelessWidget {
  final ProductModel product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              child: product.imageUrl.isNotEmpty
                  ? Image.network(
                      product.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 36),
                    )
                  : const Icon(Icons.image_not_supported, size: 36),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: AppFontSize.bodyMedium, fontWeight: FontWeight.bold, color: AppColors.dark),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Rs. ${product.price}',
                      style: TextStyle(fontSize: AppFontSize.bodySmall, color: AppColors.success, fontWeight: FontWeight.bold),
                    ),
                    if (product.featured)
                      Icon(Icons.star, color: AppColors.accent, size: AppFontSize.bodySmall),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}