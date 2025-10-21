import 'dart:async';
import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:aquarriors_game/entities/sea_animal.dart';
import 'package:aquarriors_game/worlds/ocean.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RescueDialog extends StatefulWidget {
  final String fishType;
  final AquarriorsGame game;
  const RescueDialog({super.key, required this.fishType, required this.game});

  @override
  State<RescueDialog> createState() => _RescueDialogState();
}

class _RescueDialogState extends State<RescueDialog> {
  int _countdown = 5;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        setState(() {
          _countdown--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _handleFreeFish() {
    widget.game.overlays.remove("Rescue ${widget.fishType} Dialog");
  }

  void _handleKeepFishInAquarium() {
    // Check if aquarium has available slots
    final aquariumBox = Hive.box<List>("aquarium");
    final gameDataBox = Hive.box("gameData");
    final fishTank = aquariumBox.get("fishTank", defaultValue: []) ?? <SeaAnimal>[];
    final maxSlots = gameDataBox.get("aquariumSlots", defaultValue: 3);

    if (fishTank.length >= maxSlots) {
      // Show aquarium is full message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Aquarium is full! Purchase more slots or free some fish.",
          ),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }

    widget.game.overlays.remove("Rescue ${widget.fishType} Dialog");
    widget.game.overlays.add("Name ${widget.fishType} Dialog");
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
                "You rescued a ${widget.fishType}!",
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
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
                    clipBehavior: Clip.hardEdge,
                    child: Image.asset(
                      "assets/images/Sea Animal/${widget.fishType}.png",
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                      child: Text(
                    fishInfo[widget.fishType]!.description,
                    style: const TextStyle(fontSize: 12),
                  ))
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
                      onPressed: _countdown == 0 ? _handleKeepFishInAquarium : null,
                      elevation: 0,
                      color: Colors.blueGrey,
                      disabledColor: Colors.grey,
                      child: Text(
                        _countdown > 0 ? "Keep in Aquarium ($_countdown)" : "Keep in Aquarium",
                        style: TextStyle(
                          color: _countdown > 0 ? Colors.white60 : Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: MaterialButton(
                      onPressed: _countdown == 0 ? _handleFreeFish : null,
                      elevation: 0,
                      color: Colors.blue,
                      disabledColor: Colors.grey,
                      child: Text(
                        _countdown > 0 ? "Free ($_countdown)" : "Free",
                        style: TextStyle(
                          color: _countdown > 0 ? Colors.white60 : Colors.white,
                          fontSize: 12,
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
  }
}
