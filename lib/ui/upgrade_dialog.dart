import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/hive_flutter.dart';

class UpgradeDialog extends StatelessWidget {
  final AquarriorsGame game;
  const UpgradeDialog({super.key, required this.game});

  void _handleCancel() {
    game.overlays.remove("Upgrade Dialog");
  }

  void _handleBoatUpgrade(int currentCoins) {
    if (currentCoins >= 500) {
      final box = Hive.box("gameData");
      box.put("coins", currentCoins - 500);
      // TODO: Implement boat speed upgrade logic
    }
  }

  void _handleHookUpgrade(int currentCoins) {
    if (currentCoins >= 765) {
      final box = Hive.box("gameData");
      box.put("coins", currentCoins - 765);
      // TODO: Implement hook length upgrade logic
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box("gameData").listenable(),
      builder: (context, box, widget) {
        final currentCoins = box.get("coins", defaultValue: 0) as int;
        final canAffordBoat = currentCoins >= 500;
        final canAffordHook = currentCoins >= 765;

        return Align(
          alignment: Alignment.center,
          child: Container(
            width: 600,
            height: 450,
            margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            clipBehavior: Clip.hardEdge,
            decoration: const BoxDecoration(
              color: Color(0xff5A686D),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Container(
                      height: 40,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                      ),
                      child: const Text(
                        "Upgrade Equipment",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      child: GestureDetector(
                        onTap: _handleCancel,
                        child: SvgPicture.asset("assets/images/UI/Close.svg"),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Boat Upgrade Card
                        _buildUpgradeCard(
                          title: "Boat Upgrade",
                          subtitle: "Increase Speed",
                          description: "Upgrade your boat to move faster across the ocean",
                          imagePath: "assets/images/Player/Boat.png",
                          level: "Level 1 → Level 2",
                          benefit: "Speed +20%",
                          cost: 500,
                          canAfford: canAffordBoat,
                          onUpgrade: () => _handleBoatUpgrade(currentCoins),
                        ),
                        const SizedBox(height: 15),
                        // Hook Upgrade Card
                        _buildUpgradeCard(
                          title: "Hook Upgrade",
                          subtitle: "Increase Length",
                          description: "Extend your hook reach to collect items from deeper waters",
                          imagePath: "assets/images/UI/Hook.svg",
                          level: "Level 4 → Level 5",
                          benefit: "Length +15%",
                          cost: 765,
                          canAfford: canAffordHook,
                          onUpgrade: () => _handleHookUpgrade(currentCoins),
                          isSvg: true,
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.monetization_on, color: Colors.amber, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        "Your Coins: $currentCoins",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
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
    );
  }

  Widget _buildUpgradeCard({
    required String title,
    required String subtitle,
    required String description,
    required String imagePath,
    required String level,
    required String benefit,
    required int cost,
    required bool canAfford,
    required VoidCallback onUpgrade,
    bool isSvg = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.5),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                alignment: Alignment.center,
                clipBehavior: Clip.hardEdge,
                child: isSvg
                    ? SvgPicture.asset(
                        imagePath,
                        width: 50,
                        height: 50,
                      )
                    : Image.asset(
                        imagePath,
                        width: 60,
                        height: 60,
                      ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.amber,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white70,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Upgrade",
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white60,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      level,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: Colors.green.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    benefit,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.greenAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: MaterialButton(
              onPressed: canAfford ? onUpgrade : null,
              elevation: 0,
              color: canAfford ? Colors.blue : Colors.grey,
              disabledColor: Colors.grey.withValues(alpha: 0.5),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.monetization_on,
                    color: canAfford ? Colors.amber : Colors.white38,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    canAfford ? "Upgrade for $cost Coins" : "Not Enough Coins ($cost required)",
                    style: TextStyle(
                      color: canAfford ? Colors.white : Colors.white38,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
