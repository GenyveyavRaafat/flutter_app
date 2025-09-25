import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';

class CustomTextFormField extends StatefulWidget {
  final String? label;
  final String hintText;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final Icon? editIcon;
  final bool isPasswordField;
  final Widget? prefixIcon;

  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.validator,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.label,
    this.editIcon,
    this.prefixIcon,
    this.isPasswordField = false,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: TextFormField(
        style:TextStyles.font14blackSemiBold,
        decoration: InputDecoration(
          prefixIcon: widget.prefixIcon,
          fillColor: Colors.white,
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(
              width: 1.w,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.w,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.w,
            ),
          ),
          errorStyle:TextStyles.font14blackSemiBold.copyWith(
            color: Colors.red
          ),
          labelText: widget.label,
          hintText: widget.hintText,
          hintStyle: TextStyles.font14blackSemiBold,
          suffixIcon: widget.isPasswordField
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: ColorsManager.black,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : widget.editIcon,
        ),
        validator: widget.validator,
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText:
            widget.isPasswordField ? _obscureText : widget.obscureText,
      ),
    );
  }
}
