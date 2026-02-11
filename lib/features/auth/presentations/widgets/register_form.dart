import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile/core/components/atoms/custom_button.dart';
import 'package:mobile/core/components/molecules/custom_input.dart';
import 'package:mobile/core/components/molecules/custom_select.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/helper/color_theme.dart';

class RegisterForm extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController nipController;
  final TextEditingController divisionController;
  final TextEditingController passwordController;
  final VoidCallback onLoginPressed;
  final VoidCallback onRegisterPressed;

  const RegisterForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.nipController,
    required this.divisionController,
    required this.passwordController,
    required this.onLoginPressed,
    required this.onRegisterPressed,
  });

  @override
  _RegisterFormState createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  bool _isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Buat akun',
              style: CustomThemes.style.bold.copyWith(
                fontSize: 24.sp,
                color: context.blackWhiteColor,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Daftarkan diri anda untuk menggunakan aplikasi',
              style: CustomThemes.style.regular.copyWith(
                fontSize: 14.sp,
                color: context.greyDarkColor,
              ),
            ),
            SizedBox(height: 12.h),
            CustomInput(
              label: 'Nama Lengkap',
              hint: 'Masukkan nama lengkap anda',
              controller: widget.nameController,
            ),
            SizedBox(height: 12.h),
            CustomInput(
              label: 'Email',
              hint: 'Masukkan email anda',
              keyboardType: TextInputType.emailAddress,
              controller: widget.emailController,
            ),
            SizedBox(height: 12.h),
            CustomSelect(
              label: 'Divisi',
              hint: 'Pilih divisi anda',
              value: widget.divisionController.text,
              items: const [],
              itemLabel: (item) => item,
              onChanged: (value) {
                widget.divisionController.text = value ?? '';
              },
            ),
            SizedBox(height: 12.h),
            CustomInput(
              label: 'NIP',
              hint: 'Masukkan NIP anda',
              controller: widget.nipController,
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
            AppButton(label: 'Daftar', onPressed: widget.onRegisterPressed),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sudah punya akun? ',
                  style: CustomThemes.style.regular.copyWith(
                    fontSize: 14.sp,
                    color: context.greyDarkColor,
                  ),
                ),
                GestureDetector(
                  onTap: widget.onLoginPressed,
                  child: Text(
                    'Masuk',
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
      ),
    );
  }
}
