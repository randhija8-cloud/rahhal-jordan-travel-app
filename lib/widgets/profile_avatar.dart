import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/models/user_profile.dart';

/// Round avatar with a gradient chosen from [UserProfile.avatarIndex].
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.profile,
    this.size,
    this.glow = true,
  });

  final UserProfile profile;
  final double? size;
  final bool glow;

  static const List<List<Color>> palettes = [
    [AppColors.gold, AppColors.terracotta],
    [AppColors.teal, Color(0xFF2A7F94)],
    [Color(0xFF7C6BD6), Color(0xFF4B3FA0)],
    [Color(0xFF3C9D6B), Color(0xFF1F6B47)],
    [Color(0xFFFF8A5C), AppColors.heart],
    [Color(0xFF59B7C4), Color(0xFF3D6FB0)],
  ];

  @override
  Widget build(BuildContext context) {
    final size = this.size ?? 26.7.w;
    final colors = palettes[profile.avatarIndex % palettes.length];
    final initial =
        profile.name.isEmpty ? 'R' : profile.name.substring(0, 1).toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: glow
            ? [
                BoxShadow(
                  color: colors.last.withValues(alpha: 0.35),
                  blurRadius: size / 4,
                  offset: Offset(0, size / 9),
                ),
              ]
            : null,
      ),
      child: Text(
        initial,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.42,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
