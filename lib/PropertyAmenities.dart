import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'PropertyPhotos.dart';

class PropertyAmenitiesScreen extends StatefulWidget {
  const PropertyAmenitiesScreen({super.key});

  @override
  State<PropertyAmenitiesScreen> createState() =>
      _PropertyAmenitiesScreenState();
}

class _PropertyAmenitiesScreenState extends State<PropertyAmenitiesScreen> {
  final List<Map<String, dynamic>> amenities = [
    {'label': 'Parking', 'icon': Icons.directions_car},
    {'label': 'Swimming Pool', 'icon': Icons.pool},
    {'label': 'Gym/Fitness Center', 'icon': Icons.fitness_center},
    {'label': 'Laundry', 'icon': Icons.local_laundry_service},
    {'label': 'Balcony', 'icon': Icons.balcony},
    {'label': 'AC Conditioning', 'icon': Icons.ac_unit},
    {'label': 'Internet/WiFi', 'icon': Icons.wifi},
    {'label': 'Security', 'icon': Icons.security},
    {'label': 'Elevator', 'icon': Icons.elevator},
    {'label': 'Garden', 'icon': Icons.park},
    {'label': 'Maid’s Room', 'icon': Icons.home},
    {'label': 'Storage Room', 'icon': Icons.store},
    {'label': 'Pet Friendly', 'icon': Icons.pets},
    {'label': 'Furnished', 'icon': Icons.weekend},
    {'label': 'Kitchen Appliances', 'icon': Icons.kitchen},
    {'label': 'Concierge', 'icon': Icons.person},
  ];

  final Set<String> selectedAmenities = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(244, 249, 255, 1),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 45.h,
                    width: 45.w,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("Assets/logo3.png"),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'iQaama',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromRGBO(26, 50, 86, 1),
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Center(
                child: Text(
                  'Property Amenities',
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromRGBO(26, 50, 86, 1),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  padding: EdgeInsets.all(10.w),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 16.h,
                      crossAxisSpacing: 16.w,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: amenities.length,
                    itemBuilder: (context, index) {
                      final item = amenities[index];
                      final isSelected =
                      selectedAmenities.contains(item['label']);
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedAmenities.remove(item['label']);
                            } else {
                              selectedAmenities.add(item['label']);
                            }
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: const Color.fromRGBO(244, 249, 255, 1),
                            border: Border.all(
                              color: isSelected
                                  ? const Color.fromRGBO(179, 151, 101, 1)
                                  : const Color.fromRGBO(220, 230, 245, 1),
                              width: 2.w,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                item['icon'],
                                size: 32.sp,
                                color: const Color.fromRGBO(26, 50, 86, 1),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                item['label'],
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color.fromRGBO(26, 50, 86, 1),
                                ),
                                textAlign: TextAlign.center,
                              ),
                              if (isSelected)
                                Padding(
                                  padding: EdgeInsets.only(top: 4.0.h),
                                  child: Icon(
                                    Icons.check,
                                    size: 16.sp,
                                    color: const Color.fromRGBO(179, 151, 101, 1),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Step 4 of 7 – Amenities',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color.fromRGBO(26, 50, 86, 1),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(26, 50, 86, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 32.w, vertical: 14.h),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PropertyPhotosScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

  }
}
