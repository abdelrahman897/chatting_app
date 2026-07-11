import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/services/loading_service.dart';
import 'package:chatting_app/core/services/snackbar_service.dart';
import 'package:chatting_app/core/utils/validators.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/authentication_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/text_form_field_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late final GlobalKey<FormState> _keyForm;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _keyForm = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, forgetPasswordState) {
        switch (forgetPasswordState) {
          case AuthenticationLoadingState():
            configLoading();
            EasyLoading.show(status: AppConstants.loading);
          case VerifyEmailSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(
              AppStrings.forgetPasswordSuccessMessage,
            );
            Navigator.pushNamed(
              context,
              Routes.verifyEmailRoute,
              arguments: _emailController.text,
            );
          case AuthenticationFailureState():
            EasyLoading.dismiss();
            SnackBarService.showErrorMessage(
              forgetPasswordState.failureMessage,
            );
          case _:
            break;
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: AuthenticationBody(
            title: AppConstants.forgetPassword,
            description: AppStrings.forgetPasswordMessage,
            body: Form(
              key: _keyForm,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormFieldItem(
                    key: const Key(WidgetKeys.emailFormField),
                    title: AppConstants.email,
                    hint: AppStrings.emailHint,
                    controller: _emailController,
                    validator: AppValidators.validateEmail,
                    textInputType: TextInputType.text,
                  ),
                  SizedBox(height: AppHeight.h30),
                  Text(
                    AppStrings.verifyEmailBody,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: ColorManager.grey,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
            buttonText: AppConstants.verifyEmail,
            onButtonPressed: () {
              if (_keyForm.currentState!.validate()) {
                context.read<AuthenticationBloc>().add(
                  VerifyEmailEvent(email: _emailController.text),
                );
              }
            },
            buttonKey: const Key(WidgetKeys.verifyEmailElevatedButton),
          ),
        ),
      ),
    );
  }
}
