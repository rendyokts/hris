import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/components/atoms/custom_button.dart';
import 'package:mobile/core/components/molecules/custom_input.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/helper/color_theme.dart';

class LoginForm extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onLoginPressed;
  final VoidCallback onRegisterPressed;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onLoginPressed,
    required this.onRegisterPressed,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selamat Datang',
            style: CustomThemes.style.bold.copyWith(
              fontSize: 24.sp,
              color: context.blackWhiteColor,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Masuk ke akun Anda untuk melanjutkan',
            style: CustomThemes.style.regular.copyWith(
              fontSize: 14.sp,
              color: context.greyDarkColor,
            ),
          ),
          SizedBox(height: 12.h),
          CustomInput(
            label: 'Email',
            hint: 'Masukkan email anda',
            keyboardType: TextInputType.emailAddress,
            controller: widget.emailController,
          ),
          SizedBox(height: 12.h),
          CustomInput(
            label: 'Password',
            hint: 'Masukkan password anda',
            obscureText: _isPasswordVisible,
            controller: widget.passwordController,
            suffixIcon: IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                color: context.greyDarkColor,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
          ),
          SizedBox(height: 24.h),
          AppButton(label: 'Masuk', onPressed: widget.onLoginPressed),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Belum punya akun? ',
                style: CustomThemes.style.regular.copyWith(
                  fontSize: 14.sp,
                  color: context.greyDarkColor,
                ),
              ),
              GestureDetector(
                onTap: widget.onRegisterPressed,
                child: Text(
                  'Daftar',
                  style: CustomThemes.style.semiBold.copyWith(
                    fontSize: 14.sp,
                    color: CustomColor().primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
