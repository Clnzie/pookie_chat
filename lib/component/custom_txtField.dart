import 'package:flutter/material.dart';
import 'package:pookie_chat/utils/Color.dart' show ColorUtils;
import 'package:pookie_chat/utils/Typography.dart';

class CustomTxtfield extends StatefulWidget {
  final String? hintText;
  final TextEditingController? controller;
  final bool? obscureText;
  final Widget? prefixIcon;

  const CustomTxtfield({
    super.key,
    this.hintText,
    this.controller,
    this.obscureText,
    this.prefixIcon,
  });

  @override
  State<CustomTxtfield> createState() => _CustomTxtfieldState();
}

class _CustomTxtfieldState extends State<CustomTxtfield> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.obscureText ?? false,
      style: TypographyUtils.subHeading2.copyWith(
        color: ColorUtils.tertiaryColor,
        fontWeight: FontWeight.w500,
      ),
      cursorColor: ColorUtils.btnColor,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TypographyUtils.textL_Medium.copyWith(
          color: ColorUtils.tertiaryColor.withValues(alpha: 0.6),
        ),
        prefixIcon: widget.prefixIcon,
        filled: true,
        fillColor: ColorUtils.secondaryColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18.0,
          horizontal: 16.0,
        ),
      ),
    );
  }
}
