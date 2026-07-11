import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/widget/text_field/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class TextFormFieldItem extends StatelessWidget {
  final String title;
  final String hint;
  final bool isObscured;
  final TextInputType? textInputType;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final bool readOnly;
  final bool isEditing;
  final Widget? customSuffixWidget;
  final VoidCallback? onTap;

  const TextFormFieldItem({
    super.key,
    required this.title,
    required this.hint,
    this.isObscured = false,
    this.controller,
    this.validator,
    this.textInputType,
    this.customSuffixWidget,
    this.nextFocus,
    this.focusNode,
    this.readOnly = false,
    this.isEditing = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppHeight.h16,
      children: [
        Text(
          title,
          style: context.textTheme.titleSmall?.copyWith(
            color: ColorManager.tealBlue,
          ),
        ),
        CustomTextFormField(
          hint: hint,
          controller: controller,
          customSuffixWidget:
              customSuffixWidget ??
              (isEditing
                  ? Visibility(
                      visible: readOnly,
                      child: Bounceable(
                        onTap: onTap,
                        child: Assets.icons.editIcn.svg(
                          color: ColorManager.grey,
                          width: AppWidth.w18,
                          height: AppHeight.h18,
                        ),
                      ),
                    )
                  : null),
          isObscured: isObscured,
          validator: validator,
          focusNode: focusNode,
          nextFocus: nextFocus,
          readOnly: readOnly,
        ),
      ],
    );
  }
}
