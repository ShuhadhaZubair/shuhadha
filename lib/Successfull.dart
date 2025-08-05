import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertySuccessPage extends StatelessWidget {
  const PropertySuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 249, 255),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 25.h),
                    Center(
                      child: Column(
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
                                  child: Icon(Icons.arrow_back_ios,
                                      color: Colors.black, size: 18.sp),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset('Assets/logo5.png', height: 37.h),
                                  SizedBox(width: 6.w),
                                  Text(
                                    'iQaama',
                                    style: TextStyle(
                                      fontSize: 27.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromARGB(255, 26, 50, 86),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'Success!',
                            style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A1A)),
                          ),
                          SizedBox(height: 47.h),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.w, vertical: 30.h),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 10,
                                      offset: Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(height: 40.h),
                                    Text(
                                      'Property Added Successfully!',
                                      style: TextStyle(
                                          fontSize: 19.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      'Your property listing is now live and visible to potential tenants.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 13.sp),
                                    ),
                                    SizedBox(height: 28.h),
                                    Container(
                                      padding: EdgeInsets.all(13.h),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF7F8FA),
                                        borderRadius: BorderRadius.circular(10.r),
                                        border: Border.all(color: Colors.black12),
                                      ),
                                      child: Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                            BorderRadius.circular(6.r),
                                            child: Image.asset(
                                              'Assets/bedroom.jpeg',
                                              width: 68.w,
                                              height: 68.w,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          SizedBox(width: 12.w),
                                          Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Text('2BR Apartment in Marina',
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 15.sp)),
                                              SizedBox(height: 5.h),
                                              Text('Dubai Marina',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 13.sp)),
                                              SizedBox(height: 5.h),
                                              Text('AED 8,000/month',
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 13.sp)),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 18.h),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Color(0xFF1A2F5D),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(6.r),
                                            ),
                                          ),
                                          onPressed: () {},
                                          child: Text(
                                            'View My Listing',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.sp),
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        OutlinedButton(
                                          style: OutlinedButton.styleFrom(
                                            side: BorderSide(
                                                color: Color(0xFFD1A155), width: 2),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(8.r),
                                            ),
                                          ),
                                          onPressed: () {},
                                          child: Text(
                                            'Add Another Property',
                                            style: TextStyle(
                                                color: Color(0xFFD1A155),
                                                fontWeight: FontWeight.w600,
                                                fontSize: 11.sp),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 18.h),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12.h, horizontal: 16.w),
                                      decoration: BoxDecoration(
                                        color: Color.fromARGB(255, 244, 249, 255),
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.people_alt_outlined,
                                              color: Colors.black, size: 18.sp),
                                          SizedBox(width: 6.w),
                                          Text(
                                            'Your listing will be visible to\n10,000+ active users',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 11.sp),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 23.h),
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text('Next Steps',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14.sp)),
                                    ),
                                    SizedBox(height: 10.h),
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.check,
                                                  color: Colors.black,
                                                  size: 16.sp),
                                              SizedBox(width: 6.w),
                                              Text('Respond to inquiries quickly',
                                                  style: TextStyle(fontSize: 11.sp)),
                                            ],
                                          ),
                                          SizedBox(height: 8.h),
                                          Row(
                                            children: [
                                              Icon(Icons.check,
                                                  color: Colors.black,
                                                  size: 16.sp),
                                              SizedBox(width: 6.w),
                                              Text('Keep photos updated',
                                                  style: TextStyle(fontSize: 11.sp)),
                                            ],
                                          ),
                                          SizedBox(height: 6.h),
                                          Row(
                                            children: [
                                              Icon(Icons.check,
                                                  color: Colors.black,
                                                  size: 16.sp),
                                              SizedBox(width: 6.w),
                                              Text('Monitor your listing performance',
                                                  style: TextStyle(fontSize: 11.sp)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 15.h),
                                    ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFFD1A155),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8.r)),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 40.w, vertical: 12.h),
                                      ),
                                      child: Text('Done',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14.sp)),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: -40.h,
                                left: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 40.r,
                                  backgroundColor: Color(0xFFD1A155),
                                  child: Icon(Icons.check,
                                      size: 40.sp, color: Colors.white),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }
}
