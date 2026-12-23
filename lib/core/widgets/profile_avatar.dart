import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ofoq/core/constants/app_dimensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final Uint8List? imageBytes;
  final double size;
  final bool isLoading;

  const ProfileAvatar({
    super.key,
    this.imageUrl,
    this.imageBytes,
    required this.size,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    Widget loadingSkeleton() {
      return Skeletonizer(
        enabled: true,
        effect: ShimmerEffect(
          baseColor: const Color(0xFFF1F3F5),
          highlightColor: const Color(0xFFFAFBFC),
          duration: const Duration(milliseconds: 1500),
        ),
        child: Bone.circle(size: size),
      );
    }

    Widget placeholder() {
      return Center(
        child: Icon(
          Icons.person_outline_rounded,
          color: colors.primary,
          size: AppDimensions.homeAvatarContentSize,
        ),
      );
    }

    Widget image;

    if (imageBytes != null) {
      image = Image.memory(
        imageBytes!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder(),
      );
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      image = Image.network(
        imageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return loadingSkeleton();
        },
        errorBuilder: (_, _, _) => placeholder(),
      );
    } else {
      image = isLoading ? loadingSkeleton() : placeholder();
    }

    return Container(
      width: size,
      height: size,

      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // color: colors.primary.withValues(alpha: 0.08),
      ),
      clipBehavior: Clip.antiAlias,
      child: image,
    );
  }
}
