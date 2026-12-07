import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class JobDetailsSkeleton extends StatelessWidget {
  const JobDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: const Color(0xFFF1F3F5),
        highlightColor: const Color(0xFFFAFBFC),
        duration: const Duration(milliseconds: 1500),
      ),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F5),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Bone.square(
                        size: 62,
                        borderRadius: BorderRadius.all(Radius.circular(18)),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Bone.text(words: 2),
                            SizedBox(height: 9),
                            Bone.text(words: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Bone(width: double.infinity, height: 22),
                  const SizedBox(height: 10),
                  const Bone(width: 190, height: 22),
                  const SizedBox(height: 20),
                  const Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      Bone(
                        width: 115,
                        height: 32,
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      Bone(
                        width: 95,
                        height: 32,
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Salary
            const Bone(
              width: double.infinity,
              height: 88,
              borderRadius: BorderRadius.all(Radius.circular(22)),
            ),

            const SizedBox(height: 12),

            // Quick information
            Row(
              children: const [
                Expanded(
                  child: Bone(
                    height: 88,
                    borderRadius: BorderRadius.all(Radius.circular(18)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Bone(
                    height: 88,
                    borderRadius: BorderRadius.all(Radius.circular(18)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: const [
                Expanded(
                  child: Bone(
                    height: 88,
                    borderRadius: BorderRadius.all(Radius.circular(18)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Bone(
                    height: 88,
                    borderRadius: BorderRadius.all(Radius.circular(18)),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Description sections
            for (int i = 0; i < 4; i++) ...[
              Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 14),
                color: const Color(0xFFF1F3F5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Bone.square(
                            size: 39,
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          SizedBox(width: 12),
                          Expanded(child: Bone.text(words: 2)),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Bone.text(words: 9),
                      const SizedBox(height: 10),
                      const Bone.text(words: 8),
                      const SizedBox(height: 10),
                      const Bone.text(words: 5),
                    ],
                  ),
                ),
              ),
            ],

            // Skills section
            Card(
              elevation: 0,
              margin: EdgeInsets.zero,
              color: const Color(0xFFF1F3F5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Bone.square(
                          size: 39,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        SizedBox(width: 12),
                        Bone.text(words: 2),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Wrap(
                      spacing: 8,
                      runSpacing: 10,
                      children: [
                        Bone(
                          width: 85,
                          height: 32,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        Bone(
                          width: 100,
                          height: 32,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        Bone(
                          width: 75,
                          height: 32,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        Bone(
                          width: 95,
                          height: 32,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
