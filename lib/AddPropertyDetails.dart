

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'PropertyAmenities.dart';

class PropertyDetailsScreen extends StatefulWidget {
  const PropertyDetailsScreen({super.key});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  int bedrooms = 2;
  int bathrooms = 2;
  bool isFurnished = false;
  String selectedFloor = 'Select';
  List<String> propertyTypes = ['Apartment', 'Villa', 'Studio', 'Townhouse', 'Penthouse'];
  int selectedPropertyIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(244, 249, 255, 1),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 80.w,
                    height: 61.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Image.asset("Assets/logo2.png"),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Property Details',
                    style: TextStyle(
                      fontSize: 27.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromRGBO(26, 50, 86, 1),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(250, 255, 255, 1),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Property Type',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromRGBO(26, 50, 86, 1),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(propertyTypes.length, (index) {
                              bool isSelected = selectedPropertyIndex == index;
                              return Padding(
                                padding: EdgeInsets.only(right: 8.w),
                                child: ChoiceChip(
                                  label: Text(propertyTypes[index]),
                                  selected: isSelected,
                                  selectedColor: const Color.fromRGBO(179, 151, 101, 1),
                                  backgroundColor: const Color.fromRGBO(244, 249, 255, 1),
                                  labelStyle: TextStyle(
                                    color: isSelected ? Colors.white : Colors.black87,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                    side: BorderSide.none,
                                  ),
                                  onSelected: (_) {
                                    setState(() => selectedPropertyIndex = index);
                                  },
                                ),
                              );
                            }),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        _buildTextField('e.g. Spacious 2BR Apartment in Marina'),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            Expanded(child: _buildCounter('Bedrooms', bedrooms, (val) {
                              setState(() => bedrooms = val);
                            })),
                            SizedBox(width: 16.w),
                            Expanded(child: _buildCounter('Bathrooms', bathrooms, (val) {
                              setState(() => bathrooms = val);
                            })),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        _buildTextField('Total Area', suffixText: 'sq.ft'),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                decoration: _inputDecoration(),
                                value: selectedFloor,
                                items: ['Select', 'Ground', '1st', '2nd', '3rd', 'Top']
                                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (value) => setState(() => selectedFloor = value!),
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Unfurnished', style: TextStyle(fontSize: 16.sp)),
                                  Switch(
                                    value: isFurnished,
                                    onChanged: (value) => setState(() => isFurnished = value),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'Property Description',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromRGBO(26, 50, 86, 1),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        TextField(
                          maxLines: 3,
                          decoration: _inputDecoration().copyWith(counterText: '0/1000'),
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Step 3 of 7 – Details',
                              style: TextStyle(
                                fontSize: 15.sp,
                                color: const Color.fromRGBO(26, 50, 86, 1),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromRGBO(26, 50, 86, 1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PropertyAmenitiesScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Next',
                                style: TextStyle(color: Colors.white, fontSize: 17.sp),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCounter(String label, int value, Function(int) onChange) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color.fromRGBO(26, 50, 86, 1),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: const Color.fromRGBO(244, 249, 255, 1),
            border: Border.all(color: const Color.fromRGBO(200, 220, 235, 1)),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.remove, size: 20.sp),
                onPressed: () {
                  if (value > 0) onChange(value - 1);
                },
              ),
              Expanded(
                child: Center(
                  child: Text(
                    value.toString(),
                    style: TextStyle(fontSize: 16.sp),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add, size: 20.sp),
                onPressed: () {
                  onChange(value + 1);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({String? hintText, String? suffixText}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp),
      suffixText: suffixText,
      suffixStyle: TextStyle(fontSize: 14.sp),
      filled: true,
      fillColor: const Color.fromRGBO(244, 249, 255, 1),
      contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Color.fromRGBO(200, 220, 235, 1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Color.fromRGBO(200, 220, 235, 1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: Color.fromRGBO(26, 50, 86, 1)),
      ),
    );
  }

  Widget _buildTextField(String hint, {String? suffixText}) {
    return TextField(
      style: TextStyle(fontSize: 14.sp),
      decoration: _inputDecoration(hintText: hint, suffixText: suffixText),
    );
  }


}
