import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/user_entity.dart';
import 'package:assignment/presentation/providers/user_providers.dart';
import 'animated_like_button.dart';

class CardWithFlatCurvedNotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final double w = size.width;
    final double h = size.height;

    const double cornerRadius = 58.0;
    final double notchWidth = w * 0.42;
    final double notchDepth = 14.0;

    final double centerX = w / 2;
    final double notchStart = centerX - notchWidth / 2;
    final double notchEnd = centerX + notchWidth / 2;

    final Path path = Path();

    path.moveTo(cornerRadius, 0);

    path.quadraticBezierTo(0, 0, 0, cornerRadius);

    path.lineTo(0, h);

    path.lineTo(w, h);

    path.lineTo(w, cornerRadius);

    path.quadraticBezierTo(w, 0, w - cornerRadius, 0);

    path.lineTo(notchEnd, 0);

    path.cubicTo(
      notchEnd - notchWidth * 0.25,
      0,
      centerX + notchWidth * 0.36,
      notchDepth,
      centerX + notchWidth * 0.15,
      notchDepth,
    );

    path.lineTo(centerX - notchWidth * 0.10, notchDepth);

    path.cubicTo(
      centerX - notchWidth * 0.29,
      notchDepth,
      notchStart + notchWidth * 0.36,
      0,
      notchStart,
      0,
    );

    path.lineTo(cornerRadius, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

class ProfileDetailCard extends ConsumerWidget {
  final UserEntity user;

  const ProfileDetailCard({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLiked = ref.watch(likedUsersProvider).contains(user.id);

    return SizedBox(
      height: 230,
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 12,
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipPath(
              clipper: CardWithFlatCurvedNotchClipper(),
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(24, 46, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            '${user.firstName}, ${user.age}',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 33),
                    const Text(
                      'Location',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${user.city}, ${user.country}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 14,
            child: Transform.translate(
              offset: const Offset(6.5, 0.0),
              child: Container(
                width: 62,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),

          Positioned(
            top: 139,
            right: 24,
            child: AnimatedLikeButton(
              isLiked: isLiked,
              size: 36,
              likedColor: const Color(0xFFFF4458),
              unlikedColor: Colors.black87,
              onTap: () {
                ref.read(likedUsersProvider.notifier).toggleLike(user.id);
              },
            ),
          ),
        ],
      ),
    );
  }
}
