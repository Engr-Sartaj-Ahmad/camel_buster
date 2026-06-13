import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CachedTeamLogo extends StatelessWidget {
  final String? url;
  final double size;

  const CachedTeamLogo({
    super.key,
    this.url,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return _placeholder();
    }

    return CachedNetworkImage(
      imageUrl: url!,
      width: size,
      height: size,
      placeholder: (_, __) => _placeholder(),
      errorWidget: (_, __, ___) => _placeholder(),
      memCacheWidth: (size * 2).toInt(),
    );
  }

  Widget _placeholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(size / 4),
      ),
      child: Icon(Icons.shield, size: size * 0.5, color: AppColors.textMuted),
    );
  }
}
