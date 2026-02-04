import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthTextfield extends StatelessWidget {
  final GlobalKey? formKey;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final String? labelText;
  final String? hintText;
  final TextEditingController controller;
  const AuthTextfield({
    super.key,
    this.formKey,
    this.onChanged,
    this.validator,
    this.labelText,
    this.hintText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null)
          Column(
            children: [
              Text(labelText!),
              SizedBox(height: 4.h),
            ],
          ),
        TextFormField(
          key: formKey,
          onChanged: onChanged,
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
