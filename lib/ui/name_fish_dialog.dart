import 'dart:math';

import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:aquarriors_game/entities/sea_animal.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

const randomNames = [
  'Max',
  'Bella',
  'Charlie',
  'Luna',
  'Rocky',
  'Daisy',
  'Milo',
  'Chloe',
  'Buddy',
  'Coco',
  'Simba',
  'Rosie',
  'Leo',
  'Molly',
  'Gizmo',
  'Sophie',
  'Duke',
  'Ruby',
  'Ollie',
  'Pepper'
];

class NameFishDialog extends StatefulWidget {
  final String fishType;
  final AquarriorsGame game;
  const NameFishDialog({super.key, required this.fishType, required this.game});

  @override
  State<NameFishDialog> createState() => _NameFishDialogState();
}

class _NameFishDialogState extends State<NameFishDialog> {
  late String randomName;

  @override
  void initState() {
    super.initState();
    _generateRandomName();
  }

  void _generateRandomName() {
    setState(() {
      randomName = randomNames[Random().nextInt(randomNames.length)];
    });
  }

  void _handleKeepFishInAquarium() {
    final box = Hive.box<List>("aquarium");
    final fishTank = box.get("fishTank", defaultValue: []) ?? <SeaAnimal>[];
    final newFish = SeaAnimal(
      customName: randomName,
      type: widget.fishType,
      displaySize: Random().nextDouble() * 50 + 50,
      description: "",
    );
    box.put("fishTank", fishTank..add(newFish));

    widget.game.overlays.remove("Name ${widget.fishType} Dialog");
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 400,
        height: 200,
        margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        decoration: const BoxDecoration(
          color: Color(0xff5A686D),
          borderRadius: BorderRadius.all(Radius.circular(8)),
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
              child: Text(
                "Name your new ${widget.fishType}!",
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Material(
                color: Colors.black.withValues(alpha: 0.2),
                borderRadius: const BorderRadius.all(Radius.circular(4)),
                clipBehavior: Clip.hardEdge,
                child: InkWell(
                  onTap: _generateRandomName,
                  child: Container(
                    width: 180,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          randomName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Icon(
                          Icons.replay,
                          color: Colors.white,
                          size: 20,
                        )
                      ],
                    ),
                  ),
                ),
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
                      onPressed: _handleKeepFishInAquarium,
                      elevation: 0,
                      color: Colors.blueGrey,
                      child: const Text(
                        "Confirm",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
