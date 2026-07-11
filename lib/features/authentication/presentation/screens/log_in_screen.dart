import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/services/snackbar_service.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/authentication_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/log_in_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/toggle_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});
  @override
  State<LogInScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LogInScreen> {
  late final GlobalKey<FormState> _keyForm;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final FocusNode _passwordFocusNode;
  bool isPasswordHidden = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordFocusNode = FocusNode();
    _keyForm = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, loginInState) {
        switch (loginInState) {
          case AuthenticationLoadingState():
            EasyLoading.show(status: AppConstants.loading);
          case SignInWithEmailAndPasswordSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(AppStrings.loginSuccessMessage);
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.mainLayoutRoute,
              (route) => false,
            );
          case SignInWithGoogleSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(AppStrings.loginSuccessMessage);
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.mainLayoutRoute,
              (route) => false,
            );
          case SignInWithGitHubeSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(AppStrings.loginSuccessMessage);
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.mainLayoutRoute,
              (route) => false,
            );
          case SignInWithFacebookSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(AppStrings.loginSuccessMessage);
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.mainLayoutRoute,
              (route) => false,
            );
          case AuthenticationFailureState():
            EasyLoading.dismiss();
            SnackBarService.showErrorMessage(loginInState.failureMessage);
         case _:
            break;
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: Form(
            key: _keyForm,
            child: AuthenticationBody(
              title: AppConstants.logInTitle,
              description: AppStrings.logInMessage,
              body: LogInBody(
                emailController: _emailController,
                passwordController: _passwordController,
                passwordFocusNode: _passwordFocusNode,
                passwordSuffixWidget: TogglePasswordButton(
                  isPasswordHidden: isPasswordHidden,
                  onTap: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },
                ),
                isPasswordHidden: isPasswordHidden,
                onGoogleIconTapped: () => context
                    .read<AuthenticationBloc>()
                    .add(SignInWithGoogleEvent()),
                onFacebookIconTapped: () => context
                    .read<AuthenticationBloc>()
                    .add(SignInWithFacebookEvent()),
                onGitHubIconTapped: () => context
                    .read<AuthenticationBloc>()
                    .add(SignInWithGitHubeEvent()),
              ),
              buttonText: AppConstants.login,
              onButtonPressed: () {
                if (_keyForm.currentState!.validate()) {
                  final params = SignInParams(
                    email: _emailController.text,
                    password: _passwordController.text,
                  );
                  context.read<AuthenticationBloc>().add(
                    SignInWithEmailAndPasswordEvent(params: params),
                  );
                }
              },
              buttonKey: const Key(WidgetKeys.logInElevatedButton),
            ),
          ),
        ),
      ),
    );
  }
}

/*

CustomElevatedButton(
          key: const Key(WidgetKeys.signInElevatedButton),
          customChildWidget: Text(
            context.appLocalization.login,
            style: TextStyle(fontSize: 20, color: ColorManager.white),
          ),
          onTap: () {
            if (_keyForm.currentState!.validate()) {
              final params = SignInParams(
                email: _emailController.text,
                password: _passwordController.text,
              );
              context.read<AuthenticationBloc>().add(
                SignInEvent(signInParams: params),
              );
            }
          },
        ),

*/
