import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/models/clothing_item.dart';
import '../../../../core/widgets/design_photo.dart';

class SwipeableClothingCard extends StatefulWidget {
  final ClothingItem item;
  final String buyLabel;
  final String passLabel;
  final Function(bool isBuy) onSwiped;
  final VoidCallback onShareTap;
  final VoidCallback onDetailsTap;

  const SwipeableClothingCard({
    super.key,
    required this.item,
    required this.buyLabel,
    required this.passLabel,
    required this.onSwiped,
    required this.onShareTap,
    required this.onDetailsTap,
  });

  @override
  State<SwipeableClothingCard> createState() => SwipeableClothingCardState();
}

class SwipeableClothingCardState extends State<SwipeableClothingCard>
    with SingleTickerProviderStateMixin {
  Offset _dragOffset = Offset.zero;
  bool _hapticTriggered = false;

  void swipeCard({required bool isBuy}) {
    final screenWidth = MediaQuery.of(context).size.width;
    HapticFeedback.heavyImpact();
    setState(() {
      _dragOffset = Offset(isBuy ? screenWidth * 1.5 : -screenWidth * 1.5, 0);
    });
    Future.delayed(const Duration(milliseconds: 220), () {
      if (mounted) {
        widget.onSwiped(isBuy);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final dragPercent =
        (_dragOffset.dx / (screenWidth * 0.42)).clamp(-1.0, 1.0);
    final rotationZ = dragPercent * (pi / 18);
    final rotationY = dragPercent * 0.08;

    return Center(
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _dragOffset += details.delta;
          });

          // Haptic tactile trigger when crossing the decision threshold
          if (dragPercent.abs() > 0.45 && !_hapticTriggered) {
            HapticFeedback.mediumImpact();
            _hapticTriggered = true;
          } else if (dragPercent.abs() <= 0.45 && _hapticTriggered) {
            _hapticTriggered = false;
          }
        },
        onPanEnd: (details) {
          final velocity = details.velocity.pixelsPerSecond.dx;
          if (_dragOffset.dx > screenWidth * 0.28 || velocity > 450) {
            swipeCard(isBuy: true);
          } else if (_dragOffset.dx < -screenWidth * 0.28 || velocity < -450) {
            swipeCard(isBuy: false);
          } else {
            HapticFeedback.selectionClick();
            setState(() {
              _dragOffset = Offset.zero;
              _hapticTriggered = false;
            });
          }
        },
        child: AnimatedContainer(
          duration: _dragOffset == Offset.zero
              ? const Duration(milliseconds: 320)
              : Duration.zero,
          curve: Curves.easeOutBack,
          transform: Matrix4.identity()
            ..translate(_dragOffset.dx, _dragOffset.dy)
            ..setEntry(3, 2, 0.0012) // 3D Perspective
            ..rotateY(rotationY)
            ..rotateZ(rotationZ),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(34),
              // Dynamic glowing neon halo that blooms in the direction of swipe
              boxShadow: [
                if (dragPercent > 0.05)
                  BoxShadow(
                    color: AppColors.acidGreen
                        .withValues(alpha: (dragPercent * 0.55).clamp(0.0, 0.6)),
                    blurRadius: 36,
                    spreadRadius: 8,
                  )
                else if (dragPercent < -0.05)
                  BoxShadow(
                    color: AppColors.coralRed
                        .withValues(alpha: (dragPercent.abs() * 0.55).clamp(0.0, 0.6)),
                    blurRadius: 36,
                    spreadRadius: 8,
                  )
                else
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.65),
                    blurRadius: 32,
                    offset: const Offset(0, 14),
                  ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(34),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GestureDetector(
                    onTap: widget.onDetailsTap,
                    child: DesignPhoto(widget.item.image),
                  ),

                  // Ultra-Thin Frosted Glass Multi-Layer Overlay for Depth
                  Positioned(
                    top: 14,
                    left: 14,
                    right: 14,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Creator name
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 7),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    widget.item.authorName,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 12,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Share Action Button with Glass Backdrop
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  widget.onShareTap();
                                },
                                borderRadius: BorderRadius.circular(18),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.45),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.18),
                                      width: 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.ios_share_rounded,
                                    size: 18,
                                    color: AppColors.cyberLime,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom Bento Frosted Glass Info Deck
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: ClipRRect(
                      borderRadius:
                          const BorderRadius.vertical(bottom: Radius.circular(34)),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.4),
                                Colors.black.withValues(alpha: 0.88),
                                Colors.black.withValues(alpha: 0.96),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            border: Border(
                              top: BorderSide(
                                color: Colors.white.withValues(alpha: 0.12),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                widget.item.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                  height: 1.25,
                                ),
                              ),
                              if (widget.item.description.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  widget.item.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xFFE2E8F0),
                                    fontSize: 12.5,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Animated BUY / ALIRIM Stamp (Neon Green Hologram)
                  if (dragPercent > 0.04)
                    Positioned(
                      top: 48,
                      left: 28,
                      child: Transform.rotate(
                        angle: -pi / 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: AppColors.acidGreen,
                              width: 3.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.acidGreen.withValues(alpha: 0.5),
                                blurRadius: 28,
                              ),
                            ],
                          ),
                          child: Text(
                            widget.buyLabel,
                            style: const TextStyle(
                              color: AppColors.acidGreen,
                              fontSize: 34,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Animated PASS / PAS Stamp (Crimson Laser Hologram)
                  if (dragPercent < -0.04)
                    Positioned(
                      top: 48,
                      right: 28,
                      child: Transform.rotate(
                        angle: pi / 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: AppColors.coralRed,
                              width: 3.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.coralRed.withValues(alpha: 0.5),
                                blurRadius: 28,
                              ),
                            ],
                          ),
                          child: Text(
                            widget.passLabel,
                            style: const TextStyle(
                              color: AppColors.coralRed,
                              fontSize: 34,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
