import 'dart:async';

import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/services/snackbar_service.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/authentication_body.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/verify_email_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String email;
  const VerifyEmailScreen({super.key, required this.email});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  late final TextEditingController _pinController;
  late final FocusNode _pinFocus;
  late final String code;
  static const int _resendCooldownDuration = 60;
  Timer? _resendCooldownTimer;
  int _resendSecondsRemaining = 0;
  bool get _canResend => _resendSecondsRemaining == 0;
  @override
  void initState() {
    super.initState();
    _pinController = TextEditingController();
    _pinFocus = FocusNode();
  }

  @override
  void dispose() {
    _pinController.dispose();
    _pinFocus.dispose();
    _resendCooldownTimer?.cancel();
    super.dispose();
  }

  void _startResendCooldown() {
    _resendCooldownTimer?.cancel();
    setState(() => _resendSecondsRemaining = _resendCooldownDuration);
    _resendCooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_resendSecondsRemaining <= 1) {
        timer.cancel();
        setState(() => _resendSecondsRemaining = 0);
      } else {
        setState(() => _resendSecondsRemaining--);
      }
    });
  }

  void _onResendPressed() {
    if (!_canResend) return;
    _startResendCooldown();
    context.read<AuthenticationBloc>().add(
      VerifyEmailEvent(email: widget.email),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listener: (context, verifyEmailState) {
        switch (verifyEmailState) {
          case AuthenticationLoadingState():
            EasyLoading.show(status: AppConstants.loading);
          case ConfirmVerificationCodeSuccessState():
            EasyLoading.dismiss();
            EasyLoading.showSuccess(AppConstants.success);
            Navigator.pushReplacementNamed(
              context,
              Routes.newPasswordRoute,
              arguments: {
                AppConstants.email: widget.email,
                AppConstants.resetToken: verifyEmailState.resetToken,
              },
            );
          case AuthenticationFailureState():
            EasyLoading.dismiss();
            SnackBarService.showErrorMessage(verifyEmailState.failureMessage);
          case _:
            break;
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: AuthenticationBody(
            title: AppConstants.verification,
            description: AppStrings.verifyEmailMessage,
            body: VerifyEmailBody(
              pinController: _pinController,
              pinFocus: _pinFocus,
              email: widget.email,
              onResendPressed: _canResend ? _onResendPressed : null,
              onFieldSubmitted: (value) {
                code = value;
              },
            ),
            onContinuePressed: () {
              final params = VerificationParams(
                email: widget.email,
                code: code,
              );
              context.read<AuthenticationBloc>().add(
                ConfirmVerificationCodeEvent(params: params),
              );
            },
          ),
        ),
      ),
    );
  }
}
