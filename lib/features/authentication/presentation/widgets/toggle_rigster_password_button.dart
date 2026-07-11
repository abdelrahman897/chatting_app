import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class ToggleRigsterPasswordButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isPassword;
  final bool isPasswordHidden;
  final bool isConfirmPasswordHidden;
  final bool isConfirmPassword;
  const ToggleRigsterPasswordButton({
    super.key,
    this.isPassword = false,
    this.isConfirmPassword = false,
    required this.isPasswordHidden,
    required this.isConfirmPasswordHidden,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onTap,
      child: (isPassword ? isPasswordHidden : isConfirmPasswordHidden)
          ? Assets.icons.slashEyeIcn.svg(
              color: context.customColorScheme.secondaryText,
            )
          : Icon(
              Icons.remove_red_eye_rounded,
              color: context.customColorScheme.secondaryText,
            ),
    );
  }
}
