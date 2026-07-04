import 'package:flutter/material.dart';
import 'package:chatting_app/core/extensions/app_localization.dart';
import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/values_manager.dart';

class NetworkImageError extends StatelessWidget {
  const NetworkImageError({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppHeight.h4,
        children: [
          Icon(
            Icons.error_outline_outlined,
            color: context.customColorScheme.secondaryText,
          ),
          Text(
            context.appLocalization.notFound,
            style: context.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
