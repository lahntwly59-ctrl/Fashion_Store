import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../data/app_data.dart';
import '../widgets/app_logo.dart';
import '../widgets/product_card.dart';
import '../widgets/section_title.dart';
import 'products_page.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final popular =
    AppData.products.where((p) => p.isPopular).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [

          // LOGO + SEARCH
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const AppLogo(
                    width: 200,
                    height: 130,
                  ),

                  const Spacer(),
                ],
              ),

              const SizedBox(height: 8),

              TextField(
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SearchPage(),
                    ),
                  );
                },
                decoration: const InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // HERO BANNER
          Container(
            height: 210,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1516257984-b1b4d707412e?w=1200',
                ),
                fit: BoxFit.cover,
                opacity: .50,
              ),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF181818),
                  Color(0xFF000000),
                ],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NEW COLLECTION',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    letterSpacing: 2,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  'Men’s\nEssentials',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // CATEGORIES
          SizedBox(
            height: 92,
            child: Row(
              children: AppData.categories.map((c) {
                return Expanded(
                  child: Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      borderRadius:
                      BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductsPage(
                              category: c.title,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius:
                          BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.border,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.checkroom_outlined,
                              color: AppColors.primary,
                            ),

                            const SizedBox(height: 8),

                            Text(
                              c.title,
                              maxLines: 1,
                              overflow:
                              TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 18),

          // POPULAR PICKS
          const SectionTitle(title: 'Popular Picks'),

          GridView.builder(
            itemCount: popular.length,
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: .66,
            ),
            itemBuilder: (_, i) =>
                ProductCard(product: popular[i]),
          ),

          const SizedBox(height: 18),

          // NEW ARRIVALS
          const SectionTitle(title: 'New Arrivals'),

          GridView.builder(
            itemCount: AppData.products.length,
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: .66,
            ),
            itemBuilder: (_, i) =>
                ProductCard(
                  product: AppData.products[i],
                ),
          ),
        ],
      ),
    );
  }
}