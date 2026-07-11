import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SoicalIcon extends StatelessWidget {
  final VoidCallback onTap;
  final String imageIconPath;
  const SoicalIcon({
    super.key,
    required this.onTap,
    required this.imageIconPath,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: AppWidth.w48,
        height: AppHeight.h48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.customColorScheme.primary,
          shape: BoxShape.circle,
          border: Border.all(color: context.customColorScheme.secondaryText),
        ),
        child: SvgPicture.asset(imageIconPath),
      ),
    );
  }
}
