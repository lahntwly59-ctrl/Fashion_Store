import '../models/cart_item.dart';
import '../models/category.dart';
import '../models/product.dart';

class AppData {
  static const categories = [
    FashionCategory(
      title: 'T-Shirts',
      count: 120,
      image:
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=900',
    ),
    FashionCategory(
      title: 'Shirts',
      count: 88,
      image:
      'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?w=900',
    ),
    FashionCategory(
      title: 'Pants',
      count: 64,
      image:
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=900',
    ),
    FashionCategory(
      title: 'Jackets',
      count: 52,
      image:
      'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=900',
    ),
    FashionCategory(
      title: 'Shoes',
      count: 45,
      image:
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900',
    ),
    FashionCategory(
      title: 'Accessories',
      count: 38,
      image:
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=900',
    ),
  ];

  static const products = [
    Product(
      id: 1,
      name: 'Oversize Black T-Shirt',
      category: 'T-Shirts',
      image:
      'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=900',
      description:
      'Premium cotton oversize t-shirt with a clean luxury streetwear look.',
      price: 29.99,
      oldPrice: 39.99,
      rating: 4.8,
      reviews: 128,
      sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      colors: ['Black', 'White', 'Gray', 'Olive'],
      isPopular: true,
    ),

    Product(
      id: 2,
      name: 'Linen Summer Shirt',
      category: 'Shirts',
      image:
      'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?w=900',
      description:
      'Lightweight linen shirt made for summer evenings and classy casual outfits.',
      price: 39.99,
      oldPrice: 49.99,
      rating: 4.6,
      reviews: 94,
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Beige', 'White', 'Black'],
      isNew: true,
    ),

    Product(
      id: 3,
      name: 'Bomber Jacket',
      category: 'Jackets',
      image:
      'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=900',
      description:
      'Modern bomber jacket with premium finishing for a bold daily style.',
      price: 89.99,
      oldPrice: 119.99,
      rating: 4.9,
      reviews: 211,
      sizes: ['M', 'L', 'XL'],
      colors: ['Black', 'Olive'],
      isPopular: true,
    ),

    Product(
      id: 4,
      name: 'White Sneakers',
      category: 'Shoes',
      image:
      'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900',
      description:
      'Minimal white sneakers that match streetwear, casual, and smart outfits.',
      price: 69.99,
      oldPrice: 89.99,
      rating: 4.7,
      reviews: 176,
      sizes: ['40', '41', '42', '43', '44'],
      colors: ['White', 'Black'],
    ),

    Product(
      id: 5,
      name: 'Cargo Pants',
      category: 'Pants',
      image:
      'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=900',
      description:
      'Relaxed cargo pants with functional pockets and a modern fit.',
      price: 54.99,
      oldPrice: 74.99,
      rating: 4.5,
      reviews: 77,
      sizes: ['30', '32', '34', '36'],
      colors: ['Beige', 'Black', 'Olive'],
      isNew: true,
    ),

    Product(
      id: 6,
      name: 'Luxury Watch',
      category: 'Accessories',
      image:
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=900',
      description:
      'Elegant watch for formal looks, business meetings, and special occasions.',
      price: 129.99,
      oldPrice: 159.99,
      rating: 4.8,
      reviews: 140,
      sizes: ['One Size'],
      colors: ['Silver', 'Black', 'Gold'],
    ),
  ];

  static final cart = <CartItem>[];

  static final wishlist = [
    products[0],
    products[2],
    products[3],
  ];
}