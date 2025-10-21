# Aquarriors Game - Project Documentation

## Overview

**Aquarriors** is an ocean cleanup and aquarium collection game built with Flutter using the Flame game engine. The game combines environmental education with casual gameplay mechanics where players control a fishing boat, collect trash, rescue trapped marine animals, earn coins, and build a personal aquarium collection.

## Project Type

- **Platform**: Flutter (Cross-platform mobile game)
- **Game Engine**: Flame 1.18.0
- **Architecture**: Component-based game architecture with world switching
- **Persistence**: Hive NoSQL database for local storage

---

## Core Gameplay Loop

1. **Ocean Fishing**: Control a boat with long press gestures (left/right)
2. **Cast Hook**: Use physics-based projectile motion to cast a scrapping hook
3. **Collect Items**: Hook collects trash and trapped fish during reeling
4. **Earn Rewards**: Gain coins from trash collection and fish rescue
5. **Build Collection**: Save rescued fish to personal aquarium with custom names
6. **Shop for Eco Merch**: Trade coins for real-world eco-friendly merchandise
7. **Upgrade Equipment**: Spend coins on boat and hook upgrades

---

## Project Structure

```
lib/
├── main.dart                      # Entry point, Hive init, overlay registration
├── aquarriors_game.dart          # Core game class (FlameGame)
├── constants.dart                # Global constants (waterLevel = 100)
│
├── player/                        # Player-controlled entities
│   ├── player.dart               # Main player (boat + character + controls)
│   ├── boat.dart                 # Boat sprite component
│   ├── character.dart            # Character with animations (idle/casting)
│   ├── scrapping_hook.dart       # Hook physics (projectile, circular, reeling)
│   ├── hook.dart                 # Hook collision detection
│   └── water_splash.dart         # Visual effect on water entry
│
├── entities/                      # Game objects
│   ├── sea_animal.dart           # Saved aquarium fish (Hive model)
│   ├── sea_animal.g.dart         # Generated Hive adapter
│   ├── trapped_sea_animal.dart   # Rescuable fish in ocean (caged)
│   ├── trash.dart                # Collectible ocean trash items
│   └── shop_item.dart            # Shop merchandise data model
│
├── worlds/                        # Game scenes
│   ├── ocean.dart                # Main fishing world (200 trash, 50 fish)
│   └── aquarium.dart             # Fish collection display world
│
├── scenes/                        # Visual components
│   ├── water.dart                # Water surface sprite
│   └── parallax_background.dart  # Scrolling background layers
│
└── ui/                           # Flutter overlay widgets (25 files)
    ├── Buttons: casting_button, reeling_button, upgrade_button,
    │   trash_collection_button, aquarium_button, daily_ads_button,
    │   shop_button
    ├── Dialogs: rescue_dialog, name_fish_dialog, trash_info_dialog,
    │   upgrade_dialog, new_slot_dialog, product_detail_dialog,
    │   purchase_confirmation_dialog, purchase_success_dialog
    ├── Screens: shop_screen, my_purchases_screen
    └── Panels: fish_tank_panel, coin_counter, aquarium_actions_panel,
        aquarium_back_button, trash_collection

assets/images/
├── Player/        # Boat, character, hook, casting animation (10 frames), splash
├── Sea Animal/    # 4 species: Turtle, Clown Fish, Blue Tang, Angel Fish
├── Trapped/       # Caged versions of the 4 fish species
├── Trash/         # 10 types: Aluminum Can, Plastic Bottle, Bag, Phone, etc.
├── Scenes/        # Ocean BG, Aquarium BG, Land parallax (3 layers), Sun, Water
└── UI/           # Buttons, icons (SVG + PNG)
```

---

## Key Game Systems

### 1. Player Movement System
- **Controls**: Long press left/right to move boat
- **Acceleration**: 50 px/s² (max speed 100 px/s)
- **Deceleration**: -100 px/s² when released
- **Camera**: Follows player with zoom effects during casting/reeling

### 2. Fishing Mechanics

**Phase 1: Casting**
- Projectile motion with gravity (981 px/s²)
- Launch angle: 30 degrees
- Duration: ~2 seconds airborne

**Phase 2: Hook Descending**
- Circular motion for 0.25 seconds
- Simulates searching/scraping behavior

**Phase 3: Reeling**
- Constant acceleration toward boat: -300 px/s²
- Collects items on return path

### 3. Collection System

**Trash (10 Types)**
- Rewards: 20-50 coins per item
- Educational dialogs about recyclability
- Tracked in `trashCollection` Hive box
- Goal: Collect 1000 trash for Whale Sculptor reward

**Trapped Fish (4 Species)**
- Reward: 100 coins per rescue
- Player choice: Free or Keep in aquarium
- If kept: Name fish → Save to `aquarium` Hive box

### 4. Data Persistence (Hive)

**Four Boxes:**

```dart
// gameData box
coins: int

// trashCollection box
"Aluminum Can": int
"Plastic Bottle": int
... (10 total trash types)
"total": int

// aquarium box
"fishTank": List<SeaAnimal>  // Custom name, type, size, description

// purchases box
"items": List<Map>  // Shop purchase history
  // Each item: {name, price, category, purchaseDate}
```

### 5. World System

**Ocean World**
- 200 random trash spawns
- 50 random trapped fish spawns
- Parallax scrolling background
- Active fishing gameplay

**Aquarium World**
- Loads saved fish from Hive
- Fish swim with random floating behavior (10 px/s)
- 1% chance per tick to change direction
- View/manage fish collection

**Switching**: `game.switchToOcean()` / `game.switchToAquarium()`

### 6. Shop System

**Eco-Friendly Merchandise Shop**

Players can trade their hard-earned coins for real-world eco-friendly merchandise. The shop features 12 sustainable products across 4 categories:

**Categories:**
1. **Bags** (2 items)
   - Organic Cotton Tote Bag (500 coins)
   - Recycled Ocean Plastic Backpack (1200 coins)

2. **Drinkware** (3 items)
   - Stainless Steel Tumbler (800 coins)
   - Bamboo Water Bottle (650 coins)
   - Glass Water Bottle (700 coins)

3. **Apparel** (3 items)
   - Ocean Conservation T-Shirt (600 coins)
   - Recycled Polyester Hoodie (950 coins)
   - Save The Ocean Cap (450 coins)

4. **Accessories** (4 items)
   - Bamboo Cutlery Set (400 coins)
   - Reusable Food Wrap Set (350 coins)
   - Eco-Friendly Phone Case (550 coins)
   - Solar Power Bank (1500 coins)

**Shop Features:**
- Category filtering (All, Bags, Drinkware, Apparel, Accessories)
- Product images from Unsplash
- Detailed product descriptions with eco-friendly benefits
- Real-time coin balance display
- Purchase confirmation flow
- Purchase history tracking

**Data Persistence:**
- Purchases saved in `purchases` Hive box
- Each purchase records: name, price, category, timestamp
- View all purchases in "My Purchases" screen
- Track total purchases and total coins spent

**User Flow:**
1. Click Shop Button → Browse products by category
2. Click product → View details & eco-friendly benefits
3. Purchase → Confirm purchase (if enough coins)
4. Success → View "My Purchases" or continue shopping

### 7. UI Overlay System

Uses Flame's overlay system to display Flutter widgets:

**Active Overlays:**
- Ocean: Casting Button, Reeling Button, Upgrade Button, Trash Collection Button, Aquarium Button, Shop Button, Coin Counter, Daily Ads Button
- Aquarium: Fish Tank Panel, Aquarium Actions Panel, Aquarium Back Button

**Dialog Overlays (shown on events):**
- Rescue dialogs for each fish type (4 total)
- Name Fish Dialog for saved fish
- Trash Info Dialogs for each trash type (10 total)
- Upgrade Dialog for equipment upgrades
- New Slot Dialog to expand aquarium
- Product Detail Dialogs (12 items)
- Purchase Confirmation Dialogs (12 items)
- Purchase Success Dialogs (12 items)

**Full Screen Overlays:**
- Shop Screen (product grid with filters)
- My Purchases Screen (purchase history)
- Trash Collection (trash statistics)

---

## Marine Life

### Fish Species (4 Types)
1. **Turtle**
2. **Clown Fish**
3. **Blue Tang**
4. **Angel Fish**

Each has:
- Unique sprite and description
- Trapped variant (in cage)
- Free-swimming aquarium variant
- Educational information

### Trash Types (10 Types)
1. Aluminum Can (recyclable)
2. Plastic Bottle (recyclable)
3. Plastic Bag
4. Broken Phone
5. Broken Glass
6. Broken Vase
7. Carton (recyclable)
8. Food Waste
9. Light Bulb
10. Styrofoam

Each has:
- Coin reward (20-50)
- Recyclability status
- Educational description

---

## Technical Details

### Dependencies
```yaml
flame: ^1.18.0              # 2D game engine
hive: ^2.2.3               # NoSQL database
hive_flutter: ^1.1.0       # Hive Flutter integration
flutter_svg: ^2.0.10+1     # SVG rendering
animated_flip_counter: ^0.3.4  # Coin counter animation
```

### Physics Constants
- Gravity: 981 px/s²
- Boat max speed: 100 px/s
- Hook reeling acceleration: -300 px/s²
- Fish swimming speed: 10 px/s
- Water level: 100 (y-coordinate)

### Random Behaviors
- Trash: 1% chance per tick to change direction
- Aquarium fish: 1% chance per tick to change direction
- Fish names: Random selection from 20 preset names

---

## Game Flow

```
App Launch
  └─> Initialize Hive (4 boxes: gameData, trashCollection, aquarium, purchases)
  └─> Load assets (player, fish, trash, scenes, UI)
  └─> Start in Ocean World

Ocean Gameplay
  ├─> Move boat (long press left/right)
  ├─> Cast hook (tap Cast Button)
  │   └─> Hook follows physics: projectile → circular → reeling
  ├─> Collect items (collision detection)
  │   ├─> Trash: Show info dialog → earn coins → track collection
  │   └─> Fish: Show rescue dialog → choose (Free / Keep)
  │       └─> If Keep: Name dialog → save to aquarium
  ├─> View Aquarium (tap Aquarium Button)
  ├─> Visit Shop (tap Shop Button)
  └─> Upgrade equipment (tap Upgrade Button)

Shop Gameplay
  ├─> Browse eco-friendly products by category
  ├─> View product details and eco-benefits
  ├─> Purchase items with coins (if enough balance)
  ├─> View purchase history (My Purchases)
  └─> Return to Ocean

Aquarium Gameplay
  ├─> View fish swimming
  ├─> Manage collection (Fish Tank Panel)
  ├─> Add slots (New Slot Dialog)
  └─> Back to Ocean (Back Button)

Meta Progression
  ├─> Earn coins from trash and fish
  ├─> Track trash collection (goal: 1000 for Whale Sculptor)
  ├─> Purchase real-world eco merchandise from shop
  ├─> Upgrade boat and hook
  └─> Expand aquarium slots
```

---

## Development Notes

### Architecture Patterns
- **Component-based**: Flame's ECS-style architecture
- **World switching**: Separate scenes for Ocean and Aquarium
- **Overlay system**: Flutter widgets on top of game canvas
- **Hive persistence**: Type-safe NoSQL storage with code generation

### Physics Implementation
- Custom projectile motion (parabolic arc)
- Circular motion (descending hook)
- Constant acceleration (reeling)
- Collision detection (hook with trash/fish)

### Visual Design
- Parallax scrolling for depth perception
- Sprite-based animations (casting character)
- Particle effects (water splash)
- Semi-transparent UI overlays (alpha: 0.2-0.8)

### Educational Focus
- Trash recyclability information
- Marine life descriptions
- Environmental awareness themes
- Ocean pollution impact

---

## Future Expansion Points

Based on the architecture, potential additions:

1. **More Marine Life**: Add new fish species (code supports dynamic addition)
2. **More Trash Types**: Expand trash variety and educational content
3. **Equipment System**: Fully implement upgrade mechanics (UI exists but logic incomplete)
4. **Aquarium Features**: Feed fish, collect coins, watch fish grow
5. **Daily Rewards**: Implement ads/daily login system (UI exists)
6. **Achievements**: Track milestones (Whale Sculptor is a start)
7. **Difficulty Progression**: Deeper waters, faster fish, rarer items
8. **Multiplayer**: Leaderboards for trash collection

---

## Common Development Tasks

### Adding a New Fish Species
1. Add image to `assets/images/Sea Animal/`
2. Add trapped variant to `assets/images/Trapped/`
3. Update `fishInfo` map in `ocean.dart`
4. Register overlay in `main.dart`: `"Rescue {FishName} Dialog"`
5. No code changes needed (system is data-driven)

### Adding a New Trash Type
1. Add image to `assets/images/Trash/`
2. Add entry to `trashInfo` list in `ocean.dart`
3. Register overlay in `main.dart`: `"{TrashName} Dialog"`
4. System will auto-track in Hive

### Modifying Physics
- Edit constants in `scrapping_hook.dart`:
  - Gravity: `final gravity = Vector2(0, 981);`
  - Launch angle: `angle = radians(30);`
  - Reeling acceleration: `final accel = Vector2(0, -300);`

### Changing Spawn Counts
- Edit `ocean.dart` `onLoad()`:
  - Trash: `for (var i = 0; i < 200; i++)`
  - Fish: `for (var i = 0; i < 50; i++)`

---

## Running the Project

```bash
# Get dependencies
flutter pub get

# Run code generation (for Hive)
flutter pub run build_runner build

# Run the app
flutter run

# Analyze code (should show no issues)
flutter analyze
```

---

## License & Credits

Game developed with Flutter and Flame game engine.
Educational game focused on ocean conservation and marine life awareness.

---

*Last updated: 2025-10-20*
*Status: All lint errors fixed, project ready for development*
