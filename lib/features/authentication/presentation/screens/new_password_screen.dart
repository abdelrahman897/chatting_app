import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/services/snackbar_service.dart';
import 'package:chatting_app/core/utils/validators.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/authentication_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/text_form_field_item.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/toggle_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class NewPasswordScreen extends StatefulWidget {
  final String email;
  final String resetPassword;
  const NewPasswordScreen({
    super.key,
    required this.email,
    required this.resetPassword,
  });

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  late final GlobalKey<FormState> _keyForm;
  late final TextEditingController _newPasswordController;
  bool isNewPasswordHidden = true;

  @override
  void initState() {
    super.initState();
    _newPasswordController = TextEditingController();
    _keyForm = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, newPasswordState) {
        switch (newPasswordState) {
          case AuthenticationLoadingState():
            EasyLoading.show(status: AppConstants.loading);
          case CreateNewPasswordSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(
              AppStrings.createPasswordSuccessMessage,
            );
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.logInRoute,
              (route) => false,
            );
          case AuthenticationFailureState():
            EasyLoading.dismiss();
            SnackBarService.showErrorMessage(newPasswordState.failureMessage);
          case _:
            break;
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: AuthenticationBody(
            title: AppConstants.newPasswordTitle,
            description: AppStrings.newPasswordMessage,
            body: Form(
              key: _keyForm,
              child: TextFormFieldItem(
                key: const Key(WidgetKeys.newPasswordFormField),
                title: AppConstants.newPassword,
                hint: AppStrings.newPasswordHint,
                controller: _newPasswordController,
                isObscured: isNewPasswordHidden,
                validator: AppValidators.validatePassword,
                textInputType: TextInputType.text,
                customSuffixWidget: TogglePasswordButton(
                  isPasswordHidden: isNewPasswordHidden,
                  onTap: () {
                    setState(() {
                      isNewPasswordHidden = !isNewPasswordHidden;
                    });
                  },
                ),
              ),
            ),
            buttonKey: const Key(WidgetKeys.resetPasswordElevatedButton),
            buttonText: AppConstants.resetPassword,
            onButtonPressed: () {
              if (_keyForm.currentState!.validate()) {
                final params = ResetPasswordParams(
                  email: widget.email,
                  newPassword: _newPasswordController.text,
                  resetToken: widget.resetPassword,
                );
                context.read<AuthenticationBloc>().add(
                  CreateNewPasswordEvent(params: params),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
