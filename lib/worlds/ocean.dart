import 'dart:async';
import 'dart:math';

import 'package:aquarriors_game/entities/sea_animal.dart';
import 'package:aquarriors_game/entities/trapped_sea_animal.dart';
import 'package:aquarriors_game/entities/trash.dart';
import 'package:flame/components.dart';

final trashInfo = [
  Trash(
    name: "Aluminum Can",
    description:
        "A single aluminum can thrown in the ocean can take 200-500 years to decompose! Recycling just one can saves enough energy to power a TV for 3 hours. Sea turtles often mistake cans for food, leading to injuries and death.",
    coins: 3,
    displaySize: Vector2.all(32),
    recyclable: true,
    toxicLevel: "Low",
    decompositionYears: "200-500 years",
    category: "Metal",
  ),
  Trash(
    name: "Broken Glass Bottle",
    description:
        "Glass never fully decomposes in the ocean - it can take over 1 million years! Sharp edges injure dolphins, seals, and fish. Every year, over 8 million tons of plastic and glass enter our oceans, harming 100,000 marine animals.",
    coins: 4,
    displaySize: Vector2.all(32),
    recyclable: true,
    toxicLevel: "Medium",
    decompositionYears: "1 million+ years",
    category: "Other Waste",
  ),
  Trash(
    name: "Broken Phone",
    description:
        "E-waste contains heavy metals like mercury and lead that poison ocean water for 1000+ years! These toxins accumulate in fish, then enter our food chain. Only 20% of e-waste is properly recycled worldwide.",
    coins: 5,
    displaySize: Vector2.all(32),
    recyclable: true,
    toxicLevel: "Very High",
    decompositionYears: "1000+ years",
    category: "Other Waste",
  ),
  Trash(
    name: "Broken Vase",
    description:
        "Did you know? Ceramics last FOREVER in oceans, leaching lead and cadmium that poison coral reefs! These heavy metals cause birth defects in fish and shellfish. Coral reefs support 25% of all marine life despite covering less than 1% of the ocean.",
    coins: 5,
    displaySize: Vector2.all(40),
    recyclable: false,
    toxicLevel: "High",
    decompositionYears: "Forever",
    category: "Other Waste",
  ),
  Trash(
    name: "Carton",
    description:
        "Good news! Cartons decompose in just 5 years, but still harm marine life. Seabirds mistake them for food, filling their stomachs and causing starvation. Recycling one ton of cartons saves 7,000 gallons of water and 17 trees!",
    coins: 3,
    displaySize: Vector2.all(32),
    recyclable: true,
    toxicLevel: "Low",
    decompositionYears: "5 years",
    category: "Milk Carton",
  ),
  Trash(
    name: "Food Waste",
    description:
        "While food waste decomposes in 1-6 months, it creates 'dead zones' by depleting oxygen that fish need to breathe! 1/3 of all food produced globally is wasted. Composting prevents methane emissions equal to taking millions of cars off the road.",
    coins: 2,
    displaySize: Vector2.all(32),
    recyclable: false,
    toxicLevel: "Low",
    decompositionYears: "1-6 months",
    category: "Food Waste",
  ),
  Trash(
    name: "Light Bulb",
    description:
        "Danger alert! Each broken bulb releases mercury vapor that bioaccumulates in fish, making them toxic to eat. A single gram of mercury can contaminate a 20-acre lake! LED bulbs use 75% less energy and last 25 times longer.",
    coins: 5,
    displaySize: Vector2.all(40),
    recyclable: false,
    toxicLevel: "Very High",
    decompositionYears: "Forever",
    category: "Other Waste",
  ),
  Trash(
    name: "Plastic Bag",
    description:
        "Deadly fact: Sea turtles mistake plastic bags for jellyfish, their favorite food! Over 1 million seabirds and 100,000 marine mammals die yearly from plastic entanglement. We use 5 trillion plastic bags annually - that's 160,000 every second!",
    coins: 2,
    displaySize: Vector2.all(40),
    recyclable: false,
    toxicLevel: "High",
    decompositionYears: "10-1000 years",
    category: "Other Waste",
  ),
  Trash(
    name: "Plastic Bottle",
    description:
        "Shocking truth: 1 million plastic bottles are sold EVERY MINUTE globally! They take 450 years to decompose, breaking into microplastics that fish eat. 93% of people have microplastics in their bodies. Using a reusable bottle saves 156 bottles per year!",
    coins: 2,
    displaySize: Vector2.all(40),
    recyclable: true,
    toxicLevel: "Medium",
    decompositionYears: "450 years",
    category: "Recyclable Plastic",
  ),
  Trash(
    name: "Styrofoam",
    description:
        "Styrofoam never truly biodegrades - it just breaks into billions of tiny toxic pieces! Fish, whales, and seabirds eat it, blocking their digestive systems. It makes up 30% of landfill space and releases toxic chemicals when heated.",
    coins: 3,
    displaySize: Vector2.all(40),
    recyclable: false,
    toxicLevel: "Very High",
    decompositionYears: "500+ years",
    category: "Other Waste",
  ),
];
final trappedFishInfo = [
  TrappedSeaAnimal(
    name: "Turtle",
    displaySize: Vector2.all(50),
    coins: 100,
  ),
  TrappedSeaAnimal(
    name: "Clown Fish",
    displaySize: Vector2.all(50),
    coins: 100,
  ),
  TrappedSeaAnimal(
    name: "Blue Tang",
    displaySize: Vector2.all(50),
    coins: 100,
  ),
  TrappedSeaAnimal(
    name: "Angel Fish",
    displaySize: Vector2.all(50),
    coins: 100,
  ),
];
final fishInfo = {
  "Turtle": SeaAnimal(
    customName: "",
    type: "Turtle",
    displaySize: 10,
    description:
        "Sea turtles have existed for 110 million years! They help maintain healthy seagrass beds and coral reefs. Sadly, 52% of sea turtles have eaten plastic, and 1 in 3 have become entangled in marine debris. They navigate using Earth's magnetic field!",
  ),
  "Clown Fish": SeaAnimal(
    customName: "",
    type: "Clown Fish",
    displaySize: 10,
    description:
        "All clownfish are born male and can change to female! They live in sea anemones that would sting other fish. Ocean acidification from pollution destroys their coral reef homes, threatening 75% of reefs by 2050. They communicate through popping and clicking sounds!",
  ),
  "Blue Tang": SeaAnimal(
    customName: "",
    type: "Blue Tang",
    displaySize: 10,
    description:
        'Blue tangs are surgeonfish with sharp spines for defense! They eat algae that would otherwise smother coral reefs. After "Finding Nemo," their population dropped 75% from over-collection. They can live 30+ years and play dead to escape predators!',
  ),
  "Angel Fish": SeaAnimal(
    customName: "",
    type: "Angel Fish",
    displaySize: 10,
    description:
        "Angelfish form lifelong mating pairs and territories on reefs! They eat sponges that no other fish can digest. Warming oceans from climate change cause coral bleaching, destroying 50% of their habitat. Their bright colors warn predators they taste bad!",
  ),
};

class Ocean extends World with HasGameRef {
  @override
  Future<void> onLoad() async {
    super.onLoad();

    _spawnTrash();
    _spawnTrappedSeaAnimals();
  }

  @override
  void onMount() {
    super.onMount();

    game.overlays.remove("Fish Tank Panel");
    // game.overlays.remove("Aquarium Actions Panel");
    game.overlays.remove("Aquarium Back Button");
    game.overlays.add("Casting Button");
    game.overlays.add("Upgrade Button");
    game.overlays.add("Aquarium Button");
    game.overlays.add("Trash Collection Button");
    game.overlays.add("Coin Counter");
    game.overlays.add("Daily Ads Button");
    game.overlays.add("Shop Button");
  }

  void _spawnTrash() {
    for (int i = 0; i < 200; i++) {
      int randomIndex = Random().nextInt(10);
      final randomTrash = trashInfo[randomIndex];
      add(Trash(
        name: randomTrash.name,
        displaySize: randomTrash.displaySize,
        description: randomTrash.description,
        coins: randomTrash.coins,
        recyclable: randomTrash.recyclable,
        toxicLevel: randomTrash.toxicLevel,
        decompositionYears: randomTrash.decompositionYears,
        category: randomTrash.category,
      ));
    }
  }

  void _spawnTrappedSeaAnimals() {
    for (int i = 0; i < 50; i++) {
      int randomIndex = Random().nextInt(trappedFishInfo.length);
      final randomTrappedFish = trappedFishInfo[randomIndex];
      add(TrappedSeaAnimal(
        name: randomTrappedFish.name,
        displaySize: randomTrappedFish.displaySize,
        coins: randomTrappedFish.coins,
      ));
    }
  }
}
