import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:flutter/material.dart';

class ShopButton extends StatelessWidget {
  const ShopButton({super.key, required this.game});
  final AquarriorsGame game;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 16,
      left: 40,
      child: GestureDetector(
        onTap: () => game.overlays.add("Shop"),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/images/UI/store.png",
              width: 32,
              height: 32,
            ),
            const SizedBox(height: 2),
            const Text(
              "Shop",
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
              ),
            )
          ],
        ),
      ),
    );
  }
}
