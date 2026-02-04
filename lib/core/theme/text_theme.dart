import 'package:cardholder/core/constants/text_sizes.dart';
import 'package:flutter/material.dart';

final class AppTextTheme {
  AppTextTheme._();

  static final AppTextTheme instance = AppTextTheme._();

  final TextTheme textTheme = TextTheme(
    headlineLarge: TextStyle(
      fontSize: TextSizes.headline,
      fontWeight: FontWeight.w700,
      color: Colors.black87,
    ),
    headlineMedium: TextStyle(
      fontSize: TextSizes.headline,
      fontWeight: FontWeight.w700,
      color: Colors.black87,
    ),
    headlineSmall: TextStyle(
      fontSize: TextSizes.headlineSmall,
      fontWeight: FontWeight.w700,
      color: Colors.black87,
    ),
    titleLarge: TextStyle(
      fontSize: TextSizes.titleLarge,
      fontWeight: FontWeight.w600,
      color: Colors.black87,
    ),
    titleMedium: TextStyle(
      fontSize: TextSizes.titleMedium,
      fontWeight: FontWeight.w500,
      color: Colors.black87,
    ),
    bodyMedium: TextStyle(
      fontSize: TextSizes.body,
      fontWeight: FontWeight.w500,
      color: Colors.black87,
    ),
  );
}
