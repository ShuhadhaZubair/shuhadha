import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'ReviewAndConfirm.dart';

class PricingAvailabilityScreen extends StatefulWidget {
  const PricingAvailabilityScreen({super.key});

  @override
  State<PricingAvailabilityScreen> createState() =>
      _PricingAvailabilityScreenState();
}

class _PricingAvailabilityScreenState extends State<PricingAvailabilityScreen> {
  int selectedDepositIndex = 1;
  int selectedPaymentIndex = 0;
  DateTime selectedDate = DateTime(2024, 6, 1);
  final TextEditingController rentController =
  TextEditingController(text: '6.500');
  final TextEditingController commissionController = TextEditingController();

  bool electricityIncluded = true;
  bool waterIncluded = false;
  bool internetIncluded = false;
  bool maintenanceIncluded = false;

  final scaffoldColor = const Color.fromRGBO(244, 249, 255, 1);
  final cardColor = const Color.fromRGBO(250, 255, 255, 1);
  final fontColor = const Color.fromRGBO(26, 50, 86, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios, color: Colors.black),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset('Assets/logo5.png', height: 30.h),
                          SizedBox(width: 8.w),
                          Text(
                            'iQaama',
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                              color: fontColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Center(
                    child: Text(
                      'Pricing & Availability',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: fontColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text('Monthly Rent',
                      style: TextStyle(
                          color: fontColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp)),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.all(14.w),
                          decoration: BoxDecoration(
                            border:
                            Border.all(color: scaffoldColor.withOpacity(0.8)),
                            borderRadius: BorderRadius.circular(12.r),
                            color: scaffoldColor,
                          ),
                          child: Text(
                            'AED',
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        flex: 3,
                        child: TextField(
                          controller: rentController,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: 15.sp, fontWeight: FontWeight.bold),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: scaffoldColor,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide:
                              BorderSide(color: scaffoldColor.withOpacity(0.8)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text('Security Deposit',
                      style: TextStyle(
                          color: fontColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp)),
                  SizedBox(height: 12.h),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(4, (index) {
                        final options = [
                          '6 months',
                          '1 year',
                          '2 years',
                          'Flexible'
                        ];
                        bool isSelected = index == selectedDepositIndex;
                        return Padding(
                          padding: EdgeInsets.only(right: 5.w),
                          child: GestureDetector(
                            onTap: () {
                              setState(() => selectedDepositIndex = index);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 13.w, vertical: 7.h),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.indigo.shade50),
                                color: isSelected ? fontColor : scaffoldColor,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Text(
                                options[index],
                                style: TextStyle(
                                    color: isSelected ? Colors.white : fontColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Text('Available From',
                      style: TextStyle(
                          color: fontColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp)),
                  SizedBox(height: 8.h),
                  GestureDetector(
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 14.w, vertical: 18.h),
                      decoration: BoxDecoration(
                        color: scaffoldColor,
                        border:
                        Border.all(color: scaffoldColor.withOpacity(0.8)),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_month),
                          SizedBox(width: 8.w),
                          Text(
                              '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Text('Utilities',
                      style: TextStyle(
                          color: fontColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp)),
                  SizedBox(height: 10.h),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: buildCheckboxTile(
                              'Electricity Included',
                              electricityIncluded,
                                  (v) => setState(() => electricityIncluded = v),
                            ),
                          ),
                          Expanded(
                            child: buildCheckboxTile(
                              'Water Included',
                              waterIncluded,
                                  (v) => setState(() => waterIncluded = v),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: buildCheckboxTile(
                              'Internet Included',
                              internetIncluded,
                                  (v) => setState(() => internetIncluded = v),
                            ),
                          ),
                          Expanded(
                            child: buildCheckboxTile(
                              'Maintenance Included',
                              maintenanceIncluded,
                                  (v) =>
                                  setState(() => maintenanceIncluded = v),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text('Payment Terms',
                      style: TextStyle(
                          color: fontColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp)),
                  SizedBox(height: 10.h),
                  Wrap(
                    spacing: 10.w,
                    children: List.generate(3, (index) {
                      final terms = ['Monthly', 'Quarterly', 'Annually'];
                      bool selected = index == selectedPaymentIndex;
                      return GestureDetector(
                        onTap: () => setState(() => selectedPaymentIndex = index),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 10.h),
                          decoration: BoxDecoration(
                            color: selected ? fontColor : scaffoldColor,
                            border: Border.all(color: Colors.indigo.shade50),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            terms[index],
                            style: TextStyle(
                                color: selected ? Colors.white : fontColor),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 15.h),
                  Text('Commission',
                      style: TextStyle(
                          color: fontColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp)),
                  SizedBox(height: 10.h),
                  TextField(
                    controller: commissionController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: scaffoldColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: BorderSide(color: Colors.indigo.shade100),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Step 6 of 7 – Pricing', style: TextStyle(color: fontColor)),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReviewConfirmScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: fontColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 22.w, vertical: 10.h),
                        ),
                        child: Text(
                          'Next',
                          style: TextStyle(
                              color: Colors.white, fontSize: 15.sp),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );

  }

  Widget buildCheckboxTile(String title, bool value, Function(bool) onChanged) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: Checkbox(
        value: value,
        onChanged: (val) => onChanged(val!),
        activeColor: const Color.fromRGBO(26, 50, 86, 1),
      ),
      title: Text(title, style: TextStyle(fontSize: 14.sp)),
    );
  }
}
