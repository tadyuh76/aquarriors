import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:math';

class NewSlotDialog extends StatelessWidget {
  final AquarriorsGame game;
  const NewSlotDialog({super.key, required this.game});

  int _calculateSlotCost(int currentSlots) {
    // Base cost is 100, doubles for each slot after the initial 3
    // Slot 4: 100, Slot 5: 200, Slot 6: 400, etc.
    final slotsToUnlock = currentSlots - 3;
    if (slotsToUnlock < 0) return 100;
    return 100 * pow(2, slotsToUnlock).toInt();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box("gameData").listenable(),
      builder: (context, box, widget) {
        final currentCoins = box.get("coins", defaultValue: 0);
        final currentSlots = box.get("aquariumSlots", defaultValue: 3);
        final cost = _calculateSlotCost(currentSlots);
        final canAfford = currentCoins >= cost;

        return Align(
          alignment: Alignment.center,
          child: Container(
            width: 360,
            height: 220,
            margin: const EdgeInsets.symmetric(vertical: 30),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                  child: const Text(
                    "Unlock Aquarium Slot",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.5), width: 2),
                          borderRadius: const BorderRadius.all(Radius.circular(4)),
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                        alignment: Alignment.center,
                        clipBehavior: Clip.hardEdge,
                        child: SvgPicture.asset(
                          "assets/images/UI/Plus.svg",
                          width: 50,
                          height: 50,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Add 1 more slot",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Current: $currentSlots slots",
                            style: const TextStyle(fontSize: 11, color: Colors.white70),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: MaterialButton(
                          onPressed: () {
                            game.overlays.remove("New Slot Dialog");
                          },
                          elevation: 0,
                          color: Colors.blueGrey,
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: MaterialButton(
                          onPressed: canAfford
                              ? () {
                                  box.put("coins", currentCoins - cost);
                                  box.put("aquariumSlots", currentSlots + 1);
                                  game.overlays.remove("New Slot Dialog");

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          "Slot unlocked! Now you have ${currentSlots + 1} slots."),
                                      backgroundColor: Colors.green,
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                }
                              : null,
                          elevation: 0,
                          color: canAfford ? Colors.green : Colors.grey,
                          disabledColor: Colors.grey.withValues(alpha: 0.5),
                          child: Text(
                            canAfford ? "Unlock ($cost coins)" : "Not enough coins",
                            style: TextStyle(
                              color: canAfford ? Colors.white : Colors.white54,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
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
}
