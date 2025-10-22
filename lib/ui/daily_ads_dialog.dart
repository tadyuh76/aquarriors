import 'dart:async';
import 'package:aquarriors_game/aquarriors_game.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DailyAdsDialog extends StatefulWidget {
  final AquarriorsGame game;
  const DailyAdsDialog({super.key, required this.game});

  @override
  State<DailyAdsDialog> createState() => _DailyAdsDialogState();
}

class _DailyAdsDialogState extends State<DailyAdsDialog> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _canClaimReward = false;
  bool _rewardClaimed = false;
  int _watchTimeSeconds = 0;
  Timer? _watchTimer;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  @override
  void dispose() {
    _watchTimer?.cancel();
    super.dispose();
  }

  void _initializeWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
            // Start watch timer when video loads
            _startWatchTimer();
          },
        ),
      )
      ..loadRequest(
        Uri.parse('https://www.youtube.com/embed/wqoFG6o09bs'),
      );
  }

  void _startWatchTimer() {
    // Start a timer that tracks watch time
    // Enable reward after 30 seconds of watching
    _watchTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _watchTimeSeconds++;
        if (_watchTimeSeconds >= 30 && !_rewardClaimed) {
          _canClaimReward = true;
        }
      });
    });
  }

  void _claimReward() {
    if (!_canClaimReward || _rewardClaimed) return;

    // Add 50 coins to the user
    final box = Hive.box("gameData");
    final currentCoins = box.get("coins", defaultValue: 0) as int;
    box.put("coins", currentCoins + 50);

    setState(() {
      _rewardClaimed = true;
    });

    // Stop the timer
    _watchTimer?.cancel();

    // Show success message and close after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.game.overlays.remove("Daily Ads Dialog");
      }
    });
  }

  void _handleClose() {
    widget.game.overlays.remove("Daily Ads Dialog");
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
        Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.85,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Daily Reward Ad',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: _handleClose,
                      ),
                    ],
                  ),
            const SizedBox(height: 12),

            // Video Player Container
            Container(
              height: 240,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Stack(
                  children: [
                    WebViewWidget(controller: _controller),
                    if (_isLoading)
                      const Center(
                        child: CircularProgressIndicator(
                          color: Colors.blue,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Info Text
                Text(
                  _rewardClaimed
                      ? '🎉 You earned 50 coins! Closing...'
                      : _canClaimReward
                          ? 'Thanks for watching! Claim your reward now!'
                          : 'Watch for ${30 - _watchTimeSeconds} more seconds to earn 50 coins!',
                  style: TextStyle(
                    color: _rewardClaimed ? Colors.greenAccent : Colors.white70,
                    fontSize: 12,
                    fontWeight: _rewardClaimed ? FontWeight.bold : FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                // Claim Reward Button
                ElevatedButton(
                  onPressed: _canClaimReward && !_rewardClaimed ? _claimReward : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _canClaimReward && !_rewardClaimed
                        ? Colors.green
                        : Colors.grey,
                    disabledBackgroundColor: _rewardClaimed
                        ? Colors.green.shade700
                        : Colors.grey.shade700,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    _rewardClaimed
                        ? '✓ Reward Claimed! (+50 Coins)'
                        : _canClaimReward
                            ? 'Claim 50 Coins'
                            : 'Keep Watching... (${_watchTimeSeconds}s/30s)',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _canClaimReward && !_rewardClaimed
                          ? Colors.white
                          : Colors.white60,
                    ),
                  ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
