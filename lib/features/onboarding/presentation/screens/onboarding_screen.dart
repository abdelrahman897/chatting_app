import 'package:chatting_app/core/extensions/is_dark_mode.dart';
import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/features/onboarding/domain/entities/onboarding_entity.dart';
import 'package:chatting_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:chatting_app/features/onboarding/presentation/screens/onboarding_body_screen.dart';
import 'package:chatting_app/features/onboarding/presentation/widgets/onboarding_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentIndex = 0;
  bool _isNavigating = false;
  late final List<OnboardingEntity> _onboardingList;

  @override
  void initState() {
    super.initState();
    _onboardingList = OnboardingEntity.onboardingList;
    _pageController = PageController();
    _pageController.addListener(_onPageChange);
  }

  void _onPageChange() {
    final page = _pageController.page;
    if (page == null) return;
    if (page % 1 == 0) {
      setState(() => _currentIndex = page.toInt());
    }
  }

  @override
  void dispose() {
    _pageController.removeListener(_onPageChange);
    _pageController.dispose();
    super.dispose();
  }

  void _finishOnboarding() async {
    if (_isNavigating) return;
    _isNavigating = true;
    await context.read<OnboardingCubit>().completeOnboarding();
    if (mounted) {
      Navigator.pushReplacementNamed(context, Routes.logInRoute);
    }
  }

  void _goToNextPage() {
    _pageController.animateToPage(
      _currentIndex + 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
    );
  }

  void _goToPreviousPage() {
    _pageController.animateToPage(
      _currentIndex - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
    );
  }

  bool get _isLastPage => _currentIndex == _onboardingList.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:_isLastPage ? null : OnboardingAppBar(onSkipTapped: _finishOnboarding),
      body: Stack(
        children: [
          Positioned.fill(
            child: context.isDarkMode
                ? Assets.images.darkOnboardingBackgroundImg.image(fit: BoxFit.cover)
                : Assets.images.lightOnboardingBackgroundImg.image(fit: BoxFit.cover),
          ),
          PageView.builder(
            controller: _pageController,
            itemBuilder: (context, index) {
              final item = _onboardingList[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: AppWidth.w24,
                  left: AppWidth.w24,
                  bottom: AppHeight.h45,
                  top: AppHeight.h120,
                ),
                child: OnboardingBodyScreen(
                  title: item.title,
                  description: item.body,
                  imagePath: item.imagePath,
                  pageController: _pageController,
                  currentIndex: _currentIndex,
                  count: _onboardingList.length,
                  isLastPage: _isLastPage,
                  onPressedPrev: _goToPreviousPage,
                  onPressedNext: _goToNextPage,
                  onPressedGetStarted: _finishOnboarding,
                ),
              );
            },
            itemCount: _onboardingList.length,
          ),
        ],
      ),
    );
  }
}
