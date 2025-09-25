import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/helper/app_validator.dart';
import 'package:ue_app/core/routing/routes.dart';
import 'package:ue_app/core/theme/styles.dart';
import 'package:ue_app/core/widget/custom_button.dart';
import 'package:ue_app/core/widget/custom_dialog.dart';
import 'package:ue_app/core/widget/custom_error_dialog.dart';
import 'package:ue_app/core/widget/custom_loading.dart';
import 'package:ue_app/core/widget/custom_text_form_field.dart';
import 'package:ue_app/feature/register/logic/cubit/register_cubit.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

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
                  keyboardType: TextInputType.visiblePassword,
                  isPasswordField: true,
                  prefixIcon: const Icon(Icons.lock),
                  validator: (value) {
                    return AppValidator.validatePassword(value, context);
                  },
                ),
                SizedBox(height: 30.h),

                BlocConsumer<RegisterCubit, RegisterState>(
                  listener: (context, state) {
                    if (state is RegisterSuccess) {
                      showDialog(
                        context: context,
                        builder: (_) => CustomDialog(title: 'Register Successfully', message: 'تم انشاء الحساب بنجاح!',
                      ));
                    } else if (state is RegisterFailure) {
                      showDialog(
                        context: context,
                        builder: (_) => CustomErrorDialog(message: state.error),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is RegisterLoading) {
                      return CustomLoading();
                    }
                    return CustomButton(
                      text: "إنشاء حساب",
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<RegisterCubit>().register(
                                usernameController.text.trim(),
                                passwordController.text.trim(),
                              );
                        }
                      },
                    );
                  },
                ),

                SizedBox(height: 20.h),

                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed(Routes.login);
                  },
                  child: Text(
                    "تسجيل الدخول",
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
