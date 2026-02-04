import 'package:cardholder/presentation/auth/pages/signup_page.dart';
import 'package:flutter/material.dart';

mixin SignupMixin on State<SignupPage> {
  late final ValueNotifier<bool> isSignUpBtnActiveNotifier;
  late final ValueNotifier<bool> isLoginingNotifier;
  late final GlobalKey<FormState> signUpFormStateKey;
  late final GlobalKey<FormFieldState> nameFormFieldKey;
  late final GlobalKey<FormFieldState> surnameFormFieldKey;
  late final GlobalKey<FormFieldState> emailFormFieldKey;
  late final GlobalKey<FormFieldState> passwordFormFieldKey;
  late final TextEditingController nameController;
  late final TextEditingController surnameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    isSignUpBtnActiveNotifier = ValueNotifier<bool>(false);
    isLoginingNotifier = ValueNotifier<bool>(false);
    signUpFormStateKey = GlobalKey<FormState>();
    nameFormFieldKey = GlobalKey<FormFieldState>();
    surnameFormFieldKey = GlobalKey<FormFieldState>();
    emailFormFieldKey = GlobalKey<FormFieldState>();
    passwordFormFieldKey = GlobalKey<FormFieldState>();
    nameController = TextEditingController();
    surnameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    isSignUpBtnActiveNotifier.dispose();
    isLoginingNotifier.dispose();
    nameController.dispose();
    surnameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> onSignUpBtnPressed() async {
    isLoginingNotifier.value = true;
    await Future.delayed(Duration(seconds: 5));
    isLoginingNotifier.value = false;
  }

  void checkAllFormValidated() {
    if (nameController.text.isNotEmpty &&
        surnameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty) {
      if (signUpFormStateKey.currentState?.validate() ?? false) {
        isSignUpBtnActiveNotifier.value = true;
      } else {
        isSignUpBtnActiveNotifier.value = false;
      }
    }
  }

  void onChange(GlobalKey<FormFieldState> key, String newValue) {
    key.currentState?.validate();
    checkAllFormValidated();
  }

  String? nameValidator(String? newName) =>
      (newName?.trim().isNotEmpty ?? false)
      ? null
      : "Lütfen ad alanını boş bırakmayınız.";

  String? surnameValidator(String? newSurName) =>
      (newSurName?.trim().isNotEmpty ?? false)
      ? null
      : "Lütfen soyad alanını boş bırakmayınız.";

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
