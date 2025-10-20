import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AnimatedLikeButton extends StatefulWidget {
  final bool isLiked;
  final VoidCallback onTap;
  final double size;
  final Color? likedColor;
  final Color? unlikedColor;
  final List<Shadow>? shadows;

  const AnimatedLikeButton({
    super.key,
    required this.isLiked,
    required this.onTap,
    this.size = 24.0,
    this.likedColor,
    this.unlikedColor,
    this.shadows,
  });

  @override
  State<AnimatedLikeButton> createState() => _AnimatedLikeButtonState();
}

class _AnimatedLikeButtonState extends State<AnimatedLikeButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    // Trigger scale animation
    _controller.forward().then((_) {
      _controller.reverse();
    });

   
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final likedColor = widget.likedColor ?? AppTheme.likeColor;
    final unlikedColor = widget.unlikedColor ?? AppTheme.unlikeColor;

    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Icon(
          widget.isLiked ? Icons.favorite : Icons.favorite_border,
          color: widget.isLiked ? likedColor : unlikedColor,
          size: widget.size,
          shadows: widget.shadows,
        ),
      ),
    );
  }
}
