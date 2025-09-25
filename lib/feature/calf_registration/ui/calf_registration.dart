import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';
import 'package:ue_app/core/widget/custom_button.dart';
import 'package:ue_app/core/widget/custom_dropdown.dart';
import 'package:ue_app/core/widget/custom_text_form_field.dart';

import '../../calf_registration/logic/cubit/calf_registration_cubit.dart';
import '../../calf_registration/logic/cubit/calf_registration_state.dart';
import '../../calf_registration/data/model/work_order_response.dart';

class CalfRegistration extends StatefulWidget {
  const CalfRegistration({super.key});

  @override
  State<CalfRegistration> createState() => _CalfRegistrationState();
}

class _CalfRegistrationState extends State<CalfRegistration> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController calfNumberController = TextEditingController();

  String? selectedCustomer;
  String? selectedSupplier;
  String? selectedCalfType;

  @override
  void initState() {
    super.initState();
    context.read<CalfRegistrationCubit>().loadWorkOrderData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.white,
      appBar: AppBar(
        title: Text(
          'تسجيل العجول',
          style: TextStyles.font18WhiteSemiBold,
        ),
        centerTitle: true,
        backgroundColor: ColorsManager.appbarColor,
        elevation: 0,
      ),
      body: BlocBuilder<CalfRegistrationCubit, CalfRegistrationState>(
        builder: (context, state) {
          if (state is CalfRegistrationLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CalfRegistrationLoaded) {
            final WorkOrderResponse data = state.data;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Form(
                key: _formKey,
                child: Column(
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(data.orderCode,
                                  style: TextStyles.font16blackSemiBold),
                            ),
                            SizedBox(height: 20.h),

                            CustomDropdown(
                              label: 'العميل',
                              items: data.clients.map((e) => e.clientName).toList(),
                              value: selectedCustomer,
                              onChanged: (value) {
                                setState(() => selectedCustomer = value);
                              },
                            ),
                            SizedBox(height: 15.h),

                            CustomDropdown(
                              label: 'المورد',
                              items: data.suppliers.map((e) => e.supplierName).toList(),
                              value: selectedSupplier,
                              onChanged: (value) {
                                setState(() => selectedSupplier = value);
                              },
                            ),
                            SizedBox(height: 15.h),

                            CustomDropdown(
                              label: 'نوع العجول',
                              items: data.cowTypes.map((e) => e.cowType).toList(),
                              value: selectedCalfType,
                              onChanged: (value) {
                                setState(() => selectedCalfType = value);
                              },
                            ),
                            SizedBox(height: 15.h),

                            CustomTextFormField(
                              hintText: 'رقم العجل',
                              controller: calfNumberController,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'يرجى إدخال رقم العجل';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 25.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'إرسال',
                            color: Colors.green,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                // TODO: Submit logic here
                              }
                            },
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: CustomButton(
                            text: 'إنهاء',
                            color: Colors.red,
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else if (state is CalfRegistrationError) {
            return Center(child: Text('حدث خطأ: ${state.message}'));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
