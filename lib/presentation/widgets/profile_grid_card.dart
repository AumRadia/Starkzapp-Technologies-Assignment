import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_entity.dart';
import '../providers/user_providers.dart';
import 'animated_like_button.dart';

class ProfileGridCard extends ConsumerWidget {
  final UserEntity user;
  final VoidCallback onTap;

  const ProfileGridCard({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLiked = ref.watch(likedUsersProvider).contains(user.id);

    const textShadow = [
      Shadow(color: Colors.black54, blurRadius: 6, offset: Offset(0, 2)),
    ];

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'profile_image_${user.id}',
              child: CachedNetworkImage(
                imageUrl: user.pictureUrl,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                placeholder: (context, url) =>
                    Container(color: Colors.grey[300]),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.person, size: 50, color: Colors.grey),
                ),
              ),
            ),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                  stops: const [0.0, 0.5],
                ),
              ),
            ),

            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          user.firstName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22, // Adjusted font size
                            fontWeight: FontWeight.bold,
                            shadows: textShadow,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user.city,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            shadows: textShadow,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  AnimatedLikeButton(
                    isLiked: isLiked,
                    size: 28,
                    likedColor: const Color(0xFFFF4458),
                    unlikedColor: Colors.white,
                    shadows: textShadow,
                    onTap: () {
                      ref.read(likedUsersProvider.notifier).toggleLike(user.id);
                    },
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
