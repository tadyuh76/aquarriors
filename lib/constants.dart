import 'dart:math';
import 'package:flame/components.dart';

// ============================================================================
// SCENE CONSTANTS
// ============================================================================
const double waterLevel = 100;

// ============================================================================
// PLAYER CONSTANTS
// ============================================================================
// Player positioning
const double playerOffsetX = 100;
const double playerOffsetY = 130;

// Player movement
const double waterAcceleration = -100;  // Deceleration when floating
const double boatAcceleration = 50;     // Acceleration when sailing
const double boatMaxSpeed = 100;        // Maximum boat velocity

// Player casting
const int castingTime = 800;            // Animation delay before hook appears (ms)
const double extraZoom = 0.5;           // Zoom speed multiplier

// Parallax background
const double backgroundVelocityX = 3.0;
const double backgroundVelocityY = 0.0;
const double framesPerSec = 60.0;
const double parallaxThreshold = 0.005;

// ============================================================================
// HOOK PHYSICS CONSTANTS
// ============================================================================
// Hook positioning
const double scrappingHookOffsetX = 220;
const double scrappingHookOffsetY = -12;

// Projectile motion
const double gravity = 981;             // Pixels per second squared
const double launchAngle = pi / 6;      // 30 degrees
final targetDestination = Vector2(200, 0);
final baseVelocity = sqrt((pow(targetDestination.x, 2) * gravity) /
    (targetDestination.x * sin(2 * launchAngle) -
        2 * targetDestination.y * pow(cos(launchAngle), 2)));
final timeOnAir = 2 * baseVelocity * sin(launchAngle) / gravity;

// Circular motion (descending phase)
final double linelength =
    baseVelocity * baseVelocity * sin(2 * launchAngle) / gravity;
const double angularVelocity = pi / 6;
const double circularMotionPeriod = 2 * pi / angularVelocity;

// Reeling motion
const double reelingAcceleration = -300;
