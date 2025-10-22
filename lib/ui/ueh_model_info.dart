import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UehModelInfo extends StatelessWidget {
  final AquarriorsGame game;
  const UehModelInfo({super.key, required this.game});

  void _handleClose() {
    game.overlays.remove("UEH Model Info");
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Transparent black overlay
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.black.withValues(alpha: 0.7),
        ),
        // Dialog content
        Align(
          alignment: Alignment.center,
          child: Container(
            width: MediaQuery.of(context).size.height * 0.95,
            height: MediaQuery.of(context).size.height * 0.95,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            clipBehavior: Clip.hardEdge,
            decoration: const BoxDecoration(
              color: Color(0xff5A686D),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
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
                    "UEH Trash Classification Model 7",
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
                    onTap: _handleClose,
                    child: SvgPicture.asset("assets/images/UI/Close.svg"),
                  ),
                ),
              ],
            ),
            Expanded(
              child: InteractiveViewer(
                panEnabled: true,
                minScale: 0.5,
                maxScale: 4.0,
                child: Center(
                  child: Image.asset(
                    "assets/images/UI/model-7-ueh.jpg",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ],
        ),
          ),
        ),
      ],
    );
  }
}
