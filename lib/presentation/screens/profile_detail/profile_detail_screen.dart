import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/user_entity.dart';
import 'package:assignment/presentation/widgets/profile_detail_card.dart';

class ProfileDetailScreen extends ConsumerWidget {
  final UserEntity user;

  const ProfileDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 160,
            child: Hero(
              tag: 'profile_image_${user.id}',
              child: CachedNetworkImage(
                imageUrl: user.pictureUrl,
                fit: BoxFit.fill,
                placeholder: (context, url) =>
                    Container(color: Colors.grey[300]),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.person,
                    size: 100,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: topPadding + 16,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
          Positioned(
            top: topPadding + 16,
            right: 16,
            child: GestureDetector(
              onTap: () {
                // Menu action
              },
              child: const Icon(Icons.more_vert, color: Colors.white, size: 30),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ProfileDetailCard(user: user),
          ),
        ],
      ),
    );
  }
}
