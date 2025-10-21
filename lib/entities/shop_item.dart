class ShopItem {
  final String name;
  final String description;
  final int price;
  final String imageUrl;
  final String category;
  final bool isEcoFriendly;

  const ShopItem({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isEcoFriendly = true,
  });
}

// Shop inventory with eco-friendly merchandise
const List<ShopItem> shopItems = [
  // Bags
  ShopItem(
    name: 'Organic Cotton Tote Bag',
    description:
        'Eco-friendly reusable tote bag made from 100% organic cotton. Perfect for groceries and daily use. Help reduce plastic bag waste!',
    price: 500,
    imageUrl: 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400',
    category: 'Bags',
  ),
  ShopItem(
    name: 'Recycled Ocean Plastic Backpack',
    description:
        'Durable backpack made from recycled ocean plastic waste. Each bag removes 20 plastic bottles from the ocean. Water-resistant and spacious.',
    price: 1200,
    imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
    category: 'Bags',
  ),

  // Drinkware
  ShopItem(
    name: 'Stainless Steel Tumbler',
    description:
        'Double-walled insulated tumbler keeps drinks cold for 24h or hot for 12h. Say goodbye to single-use plastic cups!',
    price: 800,
    imageUrl: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=400',
    category: 'Drinkware',
  ),
  ShopItem(
    name: 'Bamboo Water Bottle',
    description:
        'Sustainable bamboo exterior with stainless steel interior. Leak-proof and BPA-free. Keep our oceans plastic-free!',
    price: 650,
    imageUrl: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=400',
    category: 'Drinkware',
  ),
  ShopItem(
    name: 'Glass Water Bottle',
    description:
        'Premium borosilicate glass bottle with protective silicone sleeve. Zero plastic, pure taste. Dishwasher safe.',
    price: 700,
    imageUrl: 'https://images.unsplash.com/photo-1523362628745-0c100150b504?w=400',
    category: 'Drinkware',
  ),

  // Apparel
  ShopItem(
    name: 'Ocean Conservation T-Shirt',
    description:
        'Soft organic cotton tee with ocean-inspired design. Every purchase supports marine conservation efforts.',
    price: 600,
    imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400',
    category: 'Apparel',
  ),
  ShopItem(
    name: 'Recycled Polyester Hoodie',
    description:
        'Cozy hoodie made from recycled plastic bottles. Warm, comfortable, and planet-friendly.',
    price: 950,
    imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400',
    category: 'Apparel',
  ),
  ShopItem(
    name: 'Save The Ocean Cap',
    description:
        'Adjustable baseball cap made from recycled materials. Protect your head and our oceans!',
    price: 450,
    imageUrl: 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=400',
    category: 'Apparel',
  ),

  // Accessories
  ShopItem(
    name: 'Bamboo Cutlery Set',
    description:
        'Portable cutlery set with fork, spoon, knife, and straw. Comes in a recycled fabric pouch. End single-use plastics!',
    price: 400,
    imageUrl: 'https://images.unsplash.com/photo-1610701596007-11502861dcfa?w=400',
    category: 'Accessories',
  ),
  ShopItem(
    name: 'Reusable Food Wrap Set',
    description:
        'Set of 3 organic cotton wraps coated with beeswax. Replace plastic wrap and keep food fresh naturally.',
    price: 350,
    imageUrl: 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=400',
    category: 'Accessories',
  ),
  ShopItem(
    name: 'Eco-Friendly Phone Case',
    description:
        'Biodegradable phone case made from plant-based materials. Protects your phone and the planet.',
    price: 550,
    imageUrl: 'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?w=400',
    category: 'Accessories',
  ),
  ShopItem(
    name: 'Solar Power Bank',
    description:
        'Portable charger with solar panel. Charge your devices using clean energy. Waterproof and durable.',
    price: 1500,
    imageUrl: 'https://images.unsplash.com/photo-1609091839311-d5365f9ff1c5?w=400',
    category: 'Accessories',
  ),
];
