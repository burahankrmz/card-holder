import 'package:cardholder/presentation/auth/mixin/signin_mixin.dart';
import 'package:cardholder/presentation/shared/buttons/auth_button.dart';
import 'package:cardholder/presentation/shared/textfields/auth_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> with SigninMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Log into account"), centerTitle: true),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 24.h, horizontal: 16.w),
        child: Form(
          key: signInFormStateKey,
          child: ListView(
            children: [
              AuthTextfield(
                formKey: emailFormFieldKey,
                controller: emailController,
                hintText: "Email adresiniz",
                labelText: "Email",
                onChanged: (value) => onChange(emailFormFieldKey, value),
                validator: emailValidator,
              ),
              SizedBox(height: 16.h),
              AuthTextfield(
                formKey: passwordFormFieldKey,
                controller: passwordController,
                hintText: "Password",
                labelText: "Password",
                onChanged: (value) => onChange(passwordFormFieldKey, value),
                validator: passwordValidator,
              ),
              SizedBox(height: 16.h),
              ValueListenableBuilder<bool>(
                valueListenable: isSignInBtnActiveNotifier,
                builder: (context, isActive, child) {
                  return ValueListenableBuilder(
                    valueListenable: isLoginingNotifier,
                    builder: (context, isLogining, child) {
                      return AuthButton(
                        btnText: "Log Into Account",
                        onPressed: onSignInBtnPressed,
                        isActive: isActive,
                        inProcessText: "Giris Yapiliyor",
                        isProcessing: isLogining,
                      );
                    }
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
