import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_styles.dart';
import 'package:flutter/material.dart';

typedef OnValidator = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  Color borderSideColor;
  String? hintText;
  String? labelText;
  TextStyle? hintStyle;
  TextStyle? labelStyle;
  Widget? prefixIcon;
  Widget? suffixIcon;
  OnValidator? validator;
  TextInputType? keyboardType;
  bool? obscureText;
  String? obscuringCharacter;
  int? maxLines;
  TextEditingController controller;

  CustomTextFormField({
    super.key,
    this.borderSideColor = AppColors.greyColor,
    this.hintText,
    this.labelText,
    this.hintStyle,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.obscureText = false,
    this.obscuringCharacter,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      maxLines: maxLines,
      keyboardType: keyboardType,
      obscureText: obscureText!,
      obscuringCharacter: obscuringCharacter ?? '.',
      controller: controller,
      decoration: InputDecoration(
        enabledBorder: builtDecorationBorder(borderSideColor: borderSideColor),
        focusedBorder: builtDecorationBorder(borderSideColor: borderSideColor),
        errorBorder: builtDecorationBorder(borderSideColor: AppColors.redColor),
        focusedErrorBorder:
            builtDecorationBorder(borderSideColor: AppColors.redColor),
        hintText: hintText,
        hintStyle: hintStyle ?? AppStyles.medium16Grey,
        labelText: labelText,
        labelStyle: labelStyle ?? AppStyles.medium16Grey,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}

OutlineInputBorder builtDecorationBorder({required Color borderSideColor}) {
  return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: borderSideColor, width: 1));
}
