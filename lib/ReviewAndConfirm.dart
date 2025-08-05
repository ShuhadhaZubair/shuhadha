import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Successfull.dart';

class ReviewConfirmScreen extends StatefulWidget {
  const ReviewConfirmScreen({super.key});

  @override
  State<ReviewConfirmScreen> createState() => _ReviewConfirmScreenState();
}

class _ReviewConfirmScreenState extends State<ReviewConfirmScreen> {
  final scaffoldColor = const Color.fromRGBO(244, 249, 255, 1);
  final cardColor = Colors.white;
  final fontColor = const Color.fromRGBO(26, 50, 86, 1);
  final highlightColor = const Color.fromRGBO(179, 151, 101, 1);

  bool agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold
      (
      backgroundColor: scaffoldColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset('Assets/logo6.png', height: 40.h),
                                SizedBox(width: 10.w),
                                Text(
                                  'iQaama',
                                  style: TextStyle(
                                    fontSize: 28.sp,
                                    fontWeight: FontWeight.bold,
                                    color: fontColor,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Review & Confirm',
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: fontColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),
                      buildSectionCard(
                        title: "Property Overview",
                        trailing: "Edit",
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("2BR Apartment",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.sp,
                                        color: fontColor)),
                                Text("Marina Promenade, Dubai Marina",
                                    style: TextStyle(
                                        color: fontColor.withOpacity(0.7))),
                                SizedBox(height: 4.h),
                                Text("AED 8.000/month",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: fontColor)),
                              ],
                            ),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.r),
                              child: Image.asset(
                                'Assets/map.png',
                                height: 60.h,
                                width: 60.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      buildSectionCard(
                        title: "Photo Gallery",
                        trailing: "Edit",
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.asset(
                                  'Assets/livingroom.jpeg',
                                  height: 80.h,
                                  width: 80.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.asset(
                                  'Assets/bedroom.jpeg',
                                  height: 80.h,
                                  width: 80.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 8.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.asset(
                                  'Assets/kitchen.jpeg',
                                  height: 80.h,
                                  width: 80.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Icon(Icons.navigate_next),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      buildSectionCard(
                        title: "Amenities",
                        trailing: "Edit",
                        child: Wrap(
                          spacing: 12.w,
                          runSpacing: 10.h,
                          children: [
                            buildAmenity(Icons.local_parking, "Parking"),
                            buildAmenity(Icons.pool, "Pool"),
                            buildAmenity(Icons.fitness_center, "Gym"),
                            buildAmenity(Icons.wifi, "AL WIFI"),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      buildSectionCard(
                        title: "Lease Terms",
                        trailing: "Edit",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text("1 Year",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: fontColor,
                                        fontSize: 13.sp)),
                                SizedBox(width: 18.w),
                                Text("Security Deposit  AED 16.000",
                                    style:
                                    TextStyle(color: fontColor, fontSize: 13.sp)),
                              ],
                            ),
                            SizedBox(height: 2.h),
                            Text("Available from; Apr 30, 2024",
                                style: TextStyle(color: fontColor, fontSize: 13.sp)),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        activeColor: fontColor,
                        value: agreedToTerms,
                        onChanged: (val) => setState(() => agreedToTerms = val!),
                        controlAffinity: ListTileControlAffinity.leading,
                        title: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "I agree to iQaama's ",
                                style: TextStyle(color: fontColor),
                              ),
                              TextSpan(
                                text: "listing terms",
                                style: TextStyle(
                                  color: fontColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Step 7 of 7 – Review",
                      style: TextStyle(
                          color: fontColor, fontWeight: FontWeight.w500)),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PropertySuccessPage(),
                          ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: highlightColor,
                      padding:
                      EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      "Publish Property",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 15.sp),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );

  }

  Widget buildSectionCard({
    required String title,
    required Widget child,
    String? trailing,
  }) {
    return Container(
      padding:  EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                      color: fontColor)),
              if (trailing != null)
                Text(trailing,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12.sp,
                        color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget buildAmenity(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20.sp, color: fontColor),
         SizedBox(width: 2.w),
        Text(label, style: TextStyle(color: fontColor,fontSize: 12.sp)),
      ],
    );
  }
}
