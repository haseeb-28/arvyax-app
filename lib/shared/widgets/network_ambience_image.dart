import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Network thumbnail with calm fallback (no layout overflow; works offline-ish).
class NetworkAmbienceImage extends StatelessWidget {
  const NetworkAmbienceImage({
    super.key,
    required this.url,
    this.assetPath,
    this.fit = BoxFit.cover,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  final String url;
  final String? assetPath;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: assetPath != null && assetPath!.isNotEmpty
          ? Image.asset(
              assetPath!,
              fit: fit,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (_, __, ___) => Container(
                color: AppTheme.mist,
                alignment: Alignment.center,
                child: Icon(Icons.image_not_supported, color: AppTheme.inkMuted.withValues(alpha: 0.5)),
              ),
            )
          : Image.network(
              url,
              fit: fit,
              width: double.infinity,
              height: double.infinity,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  color: AppTheme.mist,
                  alignment: Alignment.center,
                  child: const SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (context, error, _) => Container(
                color: AppTheme.mist,
                alignment: Alignment.center,
                child: Icon(Icons.nature_people_outlined, color: AppTheme.inkMuted.withValues(alpha: 0.5)),
              ),
            ),
    );
  }
}
