import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';
import 'package:ue_app/core/widget/custom_button.dart';

class ScanBonelessSale extends StatefulWidget {
  const ScanBonelessSale({super.key});

  @override
  State<ScanBonelessSale> createState() => _ScanBonelessSaleState();
}

class _ScanBonelessSaleState extends State<ScanBonelessSale> {
  final List<String> scannedBarcodes = [];
  String? lastScanned;
  DateTime? lastScannedTime;

  bool cameraPermissionGranted = false;
  bool isScanning = false; 

  @override
  void initState() {
    super.initState();
    _checkCameraPermission();
  }

  Future<void> _checkCameraPermission() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      status = await Permission.camera.request();
    }
    setState(() {
      cameraPermissionGranted = status.isGranted;
    });
  }

  void _openAppSettings() async {
    await openAppSettings(); 
  }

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
      ),
      body: cameraPermissionGranted
          ? Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 15.h),
                  SizedBox(
                    height: 250.h,
                    width: 250.w,
                    child: isScanning
                        ? MobileScanner(
                            onDetect: (capture) {
                              for (final barcode in capture.barcodes) {
                                final String? code = barcode.rawValue;
                                if (code != null &&
                                    !scannedBarcodes.contains(code)) {
                                  setState(() {
                                    scannedBarcodes.add(code);
                                    lastScanned = code;
                                    lastScannedTime = DateTime.now();
                                  });
                                }
                              }
                            },
                          )
                        : InkWell(
                            onTap: () {
                              setState(() {
                                isScanning = true; 
                              });
                            },
                            child: Container(
                              color: Colors.grey[300],
                              child: Icon(
                                Icons.qr_code_scanner,
                                size: 80.sp,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Text(
                      'عدد القطع: ${scannedBarcodes.length}',
                      style: TextStyles.font16blackSemiBold,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: Text(
                      lastScanned != null
                          ? 'تم مسح اخر قطعة منذ: $lastScanned - ${lastScannedTime!.hour}:${lastScannedTime!.minute.toString().padLeft(2, '0')}'
                          : 'لم يتم مسح أي قطعة بعد',
                      style: TextStyles.font14blackSemiBold,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'إرسال',
                            onPressed: () {},
                            color: Colors.green,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: CustomButton(
                            text: 'انهاء',
                            onPressed: () {},
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'يجب منح إذن الكاميرا لتشغيل المسح',
                    style: TextStyles.font16blackSemiBold,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    text: 'الذهاب الي الاعدادت',
                    onPressed: _openAppSettings,
                    color: Colors.grey,
                  )
                ],
              ),
            ),
    );
  }
}

  