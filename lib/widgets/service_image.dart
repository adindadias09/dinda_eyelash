import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ServiceImage extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  const ServiceImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
  });

  Widget _placeholder() => Container(
        width: width,
        height: height,
        color: AppColors.border,
        child: const Icon(Icons.visibility_outlined,
            color: AppColors.rose, size: 36),
      );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: (url == null || url!.isEmpty)
          ? _placeholder()
          : Image.network(
              url!,
              width: width,
              height: height,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  width: width,
                  height: height,
                  color: AppColors.border,
                  child: const Center(
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.rose),
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stack) => _placeholder(),
            ),
    );
  }
}
