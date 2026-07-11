import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/services/loading_service.dart';
import 'package:chatting_app/core/services/snackbar_service.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/authentication_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/sign_up_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/toggle_rigster_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<SignUpScreen> {
  late final GlobalKey<FormState> _keyForm;
  late final TextEditingController _nameController;
  late final TextEditingController _phoneNumberController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final FocusNode _phoneFocusNode;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  late final FocusNode _confirmPasswordFocusNode;
  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;
  bool isAllTextFormFieldEmpty = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _phoneFocusNode = FocusNode();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
    _keyForm = GlobalKey<FormState>();
    _nameController.addListener(_checkFields);
    _phoneNumberController.addListener(_checkFields);
    _emailController.addListener(_checkFields);
    _passwordController.addListener(_checkFields);
    _confirmPasswordController.addListener(_checkFields);
  }

  void _checkFields() {
    final isEmpty =
        _nameController.text.trim().isEmpty ||
        _phoneNumberController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty;

    if (isEmpty != isAllTextFormFieldEmpty) {
      setState(() {
        isAllTextFormFieldEmpty = isEmpty;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneNumberController.dispose();
    _emailFocusNode.dispose();
    _phoneFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
      listener: (context, signUpState) {
        switch (signUpState) {
          case AuthenticationLoadingState():
            configLoading();
            EasyLoading.show(status: AppConstants.loading);
          case SignUpWithCredentialsSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            SnackBarService.showSuccessMessage(AppStrings.signUpSuccessMessage);
            Navigator.pop(context);
          case AuthenticationFailureState():
            EasyLoading.dismiss();
            SnackBarService.showErrorMessage(signUpState.failureMessage);
          case _:
            break;
        }
      },
      builder: (context, signUpState) {
        return SafeArea(
          child: Scaffold(
            body: Form(
              key: _keyForm,
              child: AuthenticationBody(
                title: AppConstants.signUpTitle,
                description: AppStrings.signUpMessage,
                body: SignUpBody(
                  nameController: _nameController,
                  phoneNumberController: _phoneNumberController,
                  emailController: _emailController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController,
                  phoneFocusNode: _phoneFocusNode,
                  emailFocusNode: _emailFocusNode,
                  passwordFocusNode: _passwordFocusNode,
                  confirmPasswordFocusNode: _confirmPasswordFocusNode,
                  passwordSuffixWidget: ToggleRigsterPasswordButton(
                    onTap: () {
                      isPasswordHidden = !isPasswordHidden;
                      setState(() {});
                    },
                    isPassword: true,
                    isPasswordHidden: isPasswordHidden,
                    isConfirmPasswordHidden: isConfirmPasswordHidden,
                  ),
                  confirmPasswordSuffixWidget: ToggleRigsterPasswordButton(
                    onTap: () {
                      isConfirmPasswordHidden = !isConfirmPasswordHidden;
                      setState(() {});
                    },
                    isConfirmPassword: true,
                    isPasswordHidden: isPasswordHidden,
                    isConfirmPasswordHidden: isConfirmPasswordHidden,
                  ),
                  isPasswordHidden: isPasswordHidden,
                  isConfirmPasswordHidden: isConfirmPasswordHidden,
                ),
                buttonText: AppConstants.createAccount,
                isAllTextFormFieldEmpty: isAllTextFormFieldEmpty,
                buttonKey: const Key(WidgetKeys.signUpElevatedButton),
                onButtonPressed: () {
                  if (_keyForm.currentState!.validate()) {
                    final user = SignUpParams(
                      name: _nameController.text,
                      email: _emailController.text,
                      password: _passwordController.text,
                      phone: _phoneNumberController.text,
                    );
                    context.read<AuthenticationBloc>().add(
                      SignUpWithCredentialsEvent(params: user),
                    );
                  }
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
