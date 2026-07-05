import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:equatable/equatable.dart';

class OnboardingEntity extends Equatable {
  final String imagePath;
  final String title;
  final String body;

  const OnboardingEntity({
    required this.title,
    required this.body,
    required this.imagePath,
  });

  static List<OnboardingEntity> onboardingList = [
    OnboardingEntity(
      title: AppStrings.onboardingPageOneTitle,
      body: AppStrings.onboardingPageOneBody,
      imagePath: Assets.images.onboardingPageOneBackgroundImg.path,
    ),
    OnboardingEntity(
      title: AppStrings.onboardingPageTwoTitle,
      body: AppStrings.onboardingPageTwoBody,
      imagePath: Assets.images.onboardingPageTwoBackgroundImg.path,
    ),
    OnboardingEntity(
      title: AppStrings.onboardingPageThrTitle,
      body: AppStrings.onboardingPageThrBody,
      imagePath: Assets.images.onboardingPageThreeBackgroundImg.path,
    ),
    OnboardingEntity(
      title: AppStrings.onboardingPageFouTitle,
      body: AppStrings.onboardingPageFouBody,
      imagePath: Assets.images.onboardingPageFourBackgroundImg.path,
    ),
  ];

  @override
  List<Object?> get props => [imagePath, title, body];
}
