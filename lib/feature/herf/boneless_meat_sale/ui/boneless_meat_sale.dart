import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/routing/routes.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';
import 'package:ue_app/core/widget/custom_button.dart';
import 'package:ue_app/core/widget/custom_dropdown.dart';
import 'package:ue_app/core/widget/custom_text_form_field.dart';

class BonelessMeatSale extends StatefulWidget {
  const BonelessMeatSale({super.key});

  @override
  State<BonelessMeatSale> createState() => _BonelessMeatSaleState();
}

class _BonelessMeatSaleState extends State<BonelessMeatSale> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController numberController = TextEditingController();

  String? selectedCutType;
  String? selectedCalfType;

  final List<String> cutTypes = ['مشفي كامل', 'نصف مشفي', 'قطع صغيرة'];
  final List<String> calfTypes = ['عجل 1', 'عجل 2', 'عجل 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.white,
      appBar: AppBar(
        title: Text(
          'بيع لحم مشفي',
          style: TextStyles.font18WhiteSemiBold,
        ),
        centerTitle: true,
        backgroundColor: ColorsManager.appbarColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Card(
                elevation: 1,
                color: ColorsManager.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomDropdown(
                        label: 'نوع القطع',
                        items: cutTypes,
                        value: selectedCutType,
                        onChanged: (value) {
                          setState(() => selectedCutType = value);
                        },
                      ),
                      SizedBox(height: 15.h),

                      CustomDropdown(
                        label: 'نوع العجل',
                        items: calfTypes,
                        value: selectedCalfType,
                        onChanged: (value) {
                          setState(() => selectedCalfType = value);
                        },
                      ),

                      SizedBox(height: 15.h),

                      CustomTextFormField(
                        hintText: 'العدد',
                        controller: numberController,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                         
                        },
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 25.h),

              CustomButton(
                text: 'إرسال',
                color: Colors.green,
                onPressed: () {
                  Navigator.of(context).pushNamed(Routes.nextBonelessSale);
          
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
