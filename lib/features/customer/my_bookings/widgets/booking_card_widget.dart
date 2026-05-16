import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/core/app_routes/app_routes.dart';
import '../models/booking_model.dart';
import '../view_models/my_bookings_controller.dart';

class BookingCardWidget extends StatelessWidget {
  final BookingModel booking;

  const BookingCardWidget({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MyBookingsController>();
    final business = booking.businessId;
    final service = booking.serviceId;
    
    String imageUrl = "";
    if (business?.image != null) {
      imageUrl = controller.buildImageUrl(business!.image!);
    }

    Color statusColor = AppColors.red;
    Color statusBg = AppColors.red.withAlpha(15);
    
    if (booking.status?.toLowerCase() == "pending") {
      statusColor = const Color(0xFFFFA000); // Warm Amber
      statusBg = const Color(0xFFFFA000).withAlpha(20);
    } else if (booking.status?.toLowerCase() == "approved" || booking.status?.toLowerCase() == "successful") {
      statusColor = const Color(0xFF2E7D32); // Emerald Green
      statusBg = const Color(0xFF2E7D32).withAlpha(20);
    } else if (booking.status?.toLowerCase() == "cancelled") {
      statusColor = const Color(0xFFD32F2F); // Deep Red
      statusBg = const Color(0xFFD32F2F).withAlpha(20);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: statusColor.withAlpha(25), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.black_03.withAlpha(6),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: statusColor.withAlpha(12),
            blurRadius: 32,
            offset: const Offset(0, 16),
            spreadRadius: -12,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Business Image with Rating overlay
                  Stack(
                    children: [
                      Container(
                        width: 80.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          image: imageUrl.isNotEmpty 
                            ? DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)
                            : null,
                          color: AppColors.background,
                        ),
                        child: imageUrl.isEmpty 
                          ? Icon(Icons.storefront_rounded, color: AppColors.gery2, size: 38.sp)
                          : null,
                      ),
                      if (business?.avgRating != null && business!.avgRating! > 0)
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.black_03.withAlpha(200),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(20.r),
                                bottomRight: Radius.circular(20.r),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 10.sp),
                                SizedBox(width: 2.w),
                                CustomText(
                                  text: business.avgRating!.toStringAsFixed(1),
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(width: 16.w),

                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: CustomText(
                                text: business?.shopOrBusinessName ?? "Business Name",
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black_03,
                                maxLines: 1,
                                textAlign: TextAlign.start,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                              decoration: BoxDecoration(
                                color: statusBg,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: statusColor.withAlpha(30), width: 1),
                              ),
                              child: CustomText(
                                text: (booking.status ?? "pending").toUpperCase(),
                                fontSize: 9.sp,
                                fontWeight: FontWeight.bold,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 6.h),
                        CustomText(
                          text: service?.serviceName ?? "Service",
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.red,
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined, color: AppColors.greyShade, size: 13.sp),
                            SizedBox(width: 4.w),
                            Expanded(
                              child: CustomText(
                                text: business?.location ?? "Location not available",
                                fontSize: 12.sp,
                                textAlign: TextAlign.start,
                                fontWeight: FontWeight.w400,
                                color: AppColors.greyShade,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.background.withAlpha(220),
                    AppColors.background.withAlpha(150),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border(top: BorderSide(color: AppColors.gery2.withAlpha(20), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.access_time_filled_rounded, color: AppColors.red, size: 15.sp),
                      SizedBox(width: 8.w),
                      CustomText(
                        text: "${booking.bookingDate}  |  ${booking.from} - ${booking.to}",
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black_03.withAlpha(220),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => Get.toNamed(AppRoutes.bookingStatusScreen, arguments: booking.toJson()), 
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.red,
                            Color(0xFFE53935), // Luxury Red Shade
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.red.withAlpha(30),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CustomText(
                            text: "Details",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                          SizedBox(width: 4.w),
                          Icon(Icons.arrow_forward_ios_rounded, color: AppColors.white, size: 10.sp),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
