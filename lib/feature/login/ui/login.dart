import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/helper/app_validator.dart';
import 'package:ue_app/core/routing/routes.dart';
import 'package:ue_app/core/theme/styles.dart';
import 'package:ue_app/core/widget/custom_button.dart';
import 'package:ue_app/core/widget/custom_error_dialog.dart';
import 'package:ue_app/core/widget/custom_loading.dart';
import 'package:ue_app/core/widget/custom_text_form_field.dart';
import 'package:ue_app/feature/login/logic/cubit/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/shatat.jpg',
                    width: 120.w,
                    height: 120.h,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 40.h),
    
                CustomTextFormField(
                  hintText: "أدخل اسم المستخدم",
                  controller: usernameController,
                  keyboardType: TextInputType.text,
                  prefixIcon: const Icon(Icons.person),
                  validator: (value) {
                    return AppValidator.validateFullName(value, context);
                  },
                ),
    
                CustomTextFormField(
                  hintText: "أدخل كلمة المرور",
                  controller: passwordController,
                  keyboardType: TextInputType.text,
                  isPasswordField: true,
                  prefixIcon: const Icon(Icons.lock),
                  validator: (value) {
                    return AppValidator.validateLoginPassword(value, context);
                  },
                ),
                SizedBox(height: 30.h),
    
                BlocConsumer<LoginCubit, LoginState>(
                  listener: (context, state) {
                    if (state is LoginSuccess) {
                      Navigator.of(context).pushReplacementNamed(Routes.home);
                    } else if (state is LoginFailure) {
                        showDialog(
                                context: context,
                                builder: (_) => CustomErrorDialog(message: state.error),
                              );                
                                  }
                  },
                  builder: (context, state) {
                    if (state is LoginLoading) {
                      return CustomLoading();
                    }
                    return CustomButton(
                      text: "تسجيل الدخول",
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<LoginCubit>().login(
                                usernameController.text,
                                passwordController.text,
                              );
                        }
                      },
                    );
                  },
                ),
    
                SizedBox(height: 20.h),
    
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushNamed(Routes.register);
                  },
                  child: Text(
                    "إنشاء حساب",
                    style: TextStyles.font14blackSemiBold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
