import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'PricingAndAvailability.dart';

class PropertyPhotosScreen extends StatelessWidget {
  const PropertyPhotosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(244, 249, 255, 1),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(250, 255, 255, 1),
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 45.w,
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Image.asset("Assets/logo4.png"),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'iQaama',
                      style: TextStyle(
                        fontSize: 27.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromRGBO(26, 50, 86, 1),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  'Property Photos',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromRGBO(26, 50, 86, 1),
                  ),
                ),
                SizedBox(height: 20.h),

                Container(
                  width: double.infinity,
                  height: 100.h,
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(26, 50, 86, 1),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 50.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(179, 151, 101, 1),
                          borderRadius: BorderRadius.circular(25.r),
                        ),
                        child: Icon(Icons.camera_alt,
                            color: const Color.fromRGBO(26, 50, 86, 1),
                            size: 36.sp),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Take Photos',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _photoPreview('Assets/bedroom.jpeg'),
                    SizedBox(width: 10.w),
                    _photoPreview('Assets/livingroom.jpeg'),
                    SizedBox(width: 10.w),
                    _photoPreview('Assets/kitchen.jpeg'),
                  ],
                ),
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  height: 45.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: const Color.fromRGBO(26, 50, 86, 1), width: 2.w),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      'Add More Photos',
                      style: TextStyle(
                        color: const Color.fromRGBO(26, 50, 86, 1),
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),


                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 45.h,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(244, 249, 255, 1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.camera_alt, color: Colors.black54),
                              SizedBox(width: 6.w),
                              Text(
                                'Use Camera',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Container(
                        height: 45.h,
                        decoration: BoxDecoration(
                          color: const Color.fromRGBO(244, 249, 255, 1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.photo, color: Colors.black54),
                              SizedBox(width: 6.w),
                              Text(
                                'Choose from Gallery',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),

                // Guidelines
                Text(
                  'Photo Guidelines',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: const Color.fromRGBO(26, 50, 86, 1),
                    fontSize: 19.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '• Take well-lit photos',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '• Include all rooms',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  '• Show property features',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 16.h),

                // Photo Count
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.black26),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '3 of 10 photos added',
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.sp),
                      ),
                      Text(
                        '3 of 10 photos added',
                        style: TextStyle(fontSize: 13.sp),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),

                // Next Button
                SizedBox(
                  width: double.infinity,
                  height: 48.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(26, 50, 86, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PricingAvailabilityScreen()),
                      );
                    },
                    child: Text(
                      'Next',
                      style: TextStyle(fontSize: 18.sp, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

  }

  static Widget _photoPreview(String imagePath) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Image.asset(imagePath,
              width: 85.w, height: 85.h, fit: BoxFit.cover),
        ),
        Positioned(
          top: 4.h,
          right: 4.w,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child:  Icon(Icons.close, size: 20.sp, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
