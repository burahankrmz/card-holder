import 'package:cardholder/presentation/auth/mixin/signup_mixin.dart';
import 'package:cardholder/presentation/shared/buttons/auth_button.dart';
import 'package:cardholder/presentation/shared/textfields/auth_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> with SignupMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create New Account"), centerTitle: true),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 24.h, horizontal: 16.w),
        child: Form(
          key: signUpFormStateKey,
          child: ListView(
            children: [
              AuthTextfield(
                formKey: nameFormFieldKey,
                controller: nameController,
                hintText: "Adınız",
                labelText: "Ad",
                onChanged: (value) => onChange(nameFormFieldKey, value),
                validator: nameValidator,
              ),
              SizedBox(height: 16.h),
              AuthTextfield(
                formKey: surnameFormFieldKey,
                controller: surnameController,
                hintText: "Soyadınız",
                labelText: "Soyad",
                onChanged: (value) => onChange(surnameFormFieldKey, value),
                validator: surnameValidator,
              ),
              SizedBox(height: 16.h),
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
                valueListenable: isSignUpBtnActiveNotifier,
                builder: (context, isActive, child) {
                  return ValueListenableBuilder(
                    valueListenable: isLoginingNotifier,
                    builder: (context, isLogining, child) {
                      return AuthButton(
                        btnText: "Create An Account",
                        onPressed: onSignUpBtnPressed,
                        isActive: isActive,
                        inProcessText: "Hesap Oluşturuluyor",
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
