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
    name: 'Ocean Tote Bag',
    description:
        'Eco-friendly reusable tote bag made from 100% organic cotton. Perfect for groceries and daily use. Help reduce plastic bag waste!',
    price: 500,
    imageUrl: 'assets/images/Shop/Ocean Tote Bag.png',
    category: 'Bags',
  ),
  ShopItem(
    name: 'Ocean Backpack',
    description:
        'Durable backpack made from recycled ocean plastic waste. Each bag removes 20 plastic bottles from the ocean. Water-resistant and spacious.',
    price: 1200,
    imageUrl: 'assets/images/Shop/Ocean Backpack.png',
    category: 'Bags',
  ),

  // Drinkware
  ShopItem(
    name: 'Bamboo Tumbler',
    description:
        'Double-walled insulated tumbler keeps drinks cold for 24h or hot for 12h. Say goodbye to single-use plastic cups!',
    price: 800,
    imageUrl: 'assets/images/Shop/Bamboo Tumbler.png',
    category: 'Drinkware',
  ),
  ShopItem(
    name: 'Ocean Water Bottle',
    description:
        'Sustainable water bottle with leak-proof design. BPA-free and keeps drinks cold. Keep our oceans plastic-free!',
    price: 650,
    imageUrl: 'assets/images/Shop/Ocean Water Bottle.png',
    category: 'Drinkware',
  ),
  ShopItem(
    name: 'Ocean Cup',
    description:
        'Reusable cup made from eco-friendly materials. Perfect for your daily coffee or tea. Reduce single-use cup waste!',
    price: 550,
    imageUrl: 'assets/images/Shop/Ocean Cup.png',
    category: 'Drinkware',
  ),

  // Apparel
  ShopItem(
    name: 'Ocean Tshirt',
    description:
        'Soft organic cotton tee with ocean-inspired design. Every purchase supports marine conservation efforts.',
    price: 600,
    imageUrl: 'assets/images/Shop/Ocean Tshirt.png',
    category: 'Apparel',
  ),
  ShopItem(
    name: 'Ocean Hoodie',
    description:
        'Cozy hoodie made from recycled plastic bottles. Warm, comfortable, and planet-friendly.',
    price: 950,
    imageUrl: 'assets/images/Shop/Ocean Hoodie.png',
    category: 'Apparel',
  ),
  ShopItem(
    name: 'Ocean Cap',
    description:
        'Adjustable baseball cap made from recycled materials. Protect your head and our oceans!',
    price: 450,
    imageUrl: 'assets/images/Shop/Ocean Cap.png',
    category: 'Apparel',
  ),

  // Accessories
  ShopItem(
    name: 'Ocean Phone Case',
    description:
        'Biodegradable phone case made from plant-based materials. Protects your phone and the planet.',
    price: 550,
    imageUrl: 'assets/images/Shop/Ocean Phone Case.png',
    category: 'Accessories',
  ),
];
