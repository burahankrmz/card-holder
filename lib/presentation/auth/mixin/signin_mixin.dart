import 'package:cardholder/presentation/auth/pages/signin_page.dart';
import 'package:flutter/material.dart';

mixin SigninMixin on State<SigninPage> {
  late final ValueNotifier<bool> isSignInBtnActiveNotifier;
  late final ValueNotifier<bool> isLoginingNotifier;
  late final GlobalKey<FormState> signInFormStateKey;
  late final GlobalKey<FormFieldState> emailFormFieldKey;
  late final GlobalKey<FormFieldState> passwordFormFieldKey;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    isSignInBtnActiveNotifier = ValueNotifier<bool>(false);
    isLoginingNotifier = ValueNotifier<bool>(false);
    signInFormStateKey = GlobalKey<FormState>();
    emailFormFieldKey = GlobalKey<FormFieldState>();
    passwordFormFieldKey = GlobalKey<FormFieldState>();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    isSignInBtnActiveNotifier.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> onSignInBtnPressed() async {
    isLoginingNotifier.value = true;
    await Future.delayed(Duration(seconds: 5));
    isLoginingNotifier.value = false;
  }

  void checkAllFormValidated() {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      if (signInFormStateKey.currentState?.validate() ?? false) {
        isSignInBtnActiveNotifier.value = true;
      } else {
        isSignInBtnActiveNotifier.value = false;
      }
    }
  }

  void onChange(GlobalKey<FormFieldState> key, String newValue) {
    key.currentState?.validate();
    checkAllFormValidated();
  }

  String? emailValidator(String? newEmail) {
    final e = newEmail?.trim() ?? '';
    if (e.isEmpty) return "Lütfen geçerli bir e-posta giriniz";

    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(e) ? null : "Lütfen geçerli bir e-posta giriniz";
  }

  String? passwordValidator(String? newPassword) {
    if (newPassword != null) {
      if (newPassword.trim().isEmpty) {
        return "Lütfen şifre alanını boş bırakmayınız";
      } else if (newPassword.trim().length < 6) {
        return "Şifreniz 6 karakterden büyük olmalı";
      } else {
        return null;
      }
    } else {
      return "Lütfen şifre alanını boş bırakmayınız";
    }
  }
}
