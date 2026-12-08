import 'package:flutter/material.dart';

import '../models/service_item.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import 'service_image.dart';

class ServiceCard extends StatelessWidget {
  final ServiceItem service;
  final VoidCallback onTap;

  const ServiceCard({super.key, required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ServiceImage(url: service.imageUrl, width: 96, height: 96),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (service.tagline.isNotEmpty)
                      Text(service.tagline.toUpperCase(),
                          style: const TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              color: AppColors.rose,
                              fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(service.name,
                        style: AppTheme.heading.copyWith(fontSize: 18)),
                    const SizedBox(height: 4),
                    Text(
                      service.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 12.5, color: AppColors.muted),
                    ),
                    const SizedBox(height: 6),
                    Text(rupiah(service.price),
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.roseDark)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
