import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class JobCardSkeleton extends StatelessWidget {
  const JobCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: const Color(0xFFF1F3F5),
        highlightColor: const Color(0xFFFAFBFC),
        duration: const Duration(milliseconds: 1500),
      ),
      child: Card(
        elevation: 1,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Bone.square(
                    size: 50,
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(words: 2),
                        SizedBox(height: 8),
                        Bone.text(words: 2),
                      ],
                    ),
                  ),
                  Bone.icon(),
                ],
              ),
              const SizedBox(height: 17),
              const Bone.text(words: 3),
              const SizedBox(height: 14),
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Bone(
                    width: 85,
                    height: 30,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  Bone(
                    width: 95,
                    height: 30,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  Bone(
                    width: 80,
                    height: 30,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Row(
                children: [
                  Bone.icon(size: 17),
                  SizedBox(width: 7),
                  Expanded(child: Bone.text(words: 2)),
                  SizedBox(width: 8),
                  Bone.text(words: 2),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
