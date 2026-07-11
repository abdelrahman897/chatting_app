import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/soical_icon.dart';
import 'package:flutter/material.dart';

class SocialSection extends StatelessWidget {
  final VoidCallback onGoogleIconTapped;
  final VoidCallback onFacebookIconTapped;
  final VoidCallback onGitHubIconTapped;
  const SocialSection({
    super.key,
    required this.onGoogleIconTapped,
    required this.onFacebookIconTapped,
    required this.onGitHubIconTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SoicalIcon(
          onTap: onGoogleIconTapped,
          imageIconPath: Assets.icons.googleIcn.path,
        ),
        SizedBox(width: AppWidth.w20),
        SoicalIcon(
          onTap: onFacebookIconTapped,
          imageIconPath: Assets.icons.facebookIcn.path,
        ),
        SizedBox(width: AppWidth.w20),
        SoicalIcon(
          onTap: onGitHubIconTapped,
          imageIconPath: Assets.icons.githubIcn.path,
        ),
      ],
    );
  }
}
