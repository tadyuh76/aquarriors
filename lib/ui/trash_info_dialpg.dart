import 'dart:async';
import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:aquarriors_game/worlds/ocean.dart';
import 'package:flutter/material.dart';

class TrashInfoDialog extends StatefulWidget {
  final AquarriorsGame game;
  const TrashInfoDialog({
    super.key,
    required this.game,
    required this.trashName,
  });

  final String trashName;

  @override
  State<TrashInfoDialog> createState() => _TrashInfoDialogState();
}

class _TrashInfoDialogState extends State<TrashInfoDialog> {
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

  void _handleOK() {
    widget.game.overlays.remove("${widget.trashName} Dialog");
  }

  void _handleOpenTrashCollection() {
    widget.game.overlays.remove("${widget.trashName} Dialog");
    widget.game.overlays.add("Trash Collection");
  }

  @override
  Widget build(BuildContext context) {
    final trash = trashInfo.firstWhere((t) => t.name == widget.trashName);

    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 500,
        height: 380,
        margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        decoration: const BoxDecoration(
          color: Color(0xff5A686D),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
              ),
              child: Text(
                "You have collected: ${widget.trashName}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Image and basic info
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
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
                          child: Image.asset(
                            "assets/images/Trash/${widget.trashName}.png",
                            width: 80,
                            height: 80,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: trash.recyclable
                                      ? Colors.green.withValues(alpha: 0.7)
                                      : Colors.red.withValues(alpha: 0.7),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  trash.recyclable ? "✓ Recyclable" : "✗ Not Recyclable",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                trash.description,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.white70,
                                  height: 1.3,
                                ),
                                maxLines: 5,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    // Environmental Impact Grid
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "Environmental Information",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: _buildEnvInfo(
                                  icon: Icons.science_outlined,
                                  label: "Toxicity",
                                  value: trash.toxicLevel,
                                  color: _getToxicColor(trash.toxicLevel),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildEnvInfo(
                                  icon: Icons.schedule_outlined,
                                  label: "Decomposition",
                                  value: trash.decompositionYears,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _buildEnvInfo(
                            icon: Icons.category_outlined,
                            label: "Category",
                            value: trash.category,
                            color: Colors.blue,
                            fullWidth: true,
                          ),
                        ],
                      ),
                    ),
                  ],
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
                      onPressed: _countdown == 0 ? _handleOK : null,
                      elevation: 0,
                      color: Colors.blueGrey,
                      disabledColor: Colors.grey,
                      child: Text(
                        _countdown > 0 ? "OK ($_countdown)" : "OK",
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
                      onPressed: _countdown == 0 ? _handleOpenTrashCollection : null,
                      elevation: 0,
                      color: Colors.blue,
                      disabledColor: Colors.grey,
                      child: Text(
                        _countdown > 0 ? "View Collection ($_countdown)" : "View Collection",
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

  Widget _buildEnvInfo({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    bool fullWidth = false,
  }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: color.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            "$label: ",
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white70,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Color _getToxicColor(String toxicLevel) {
    switch (toxicLevel) {
      case "Low":
        return Colors.green;
      case "Medium":
        return Colors.orange;
      case "High":
        return Colors.deepOrange;
      case "Very High":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
