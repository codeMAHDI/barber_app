import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:barber_app/core/theme/app_colors.dart';
import 'package:barber_app/global_widgets/custom_text/custom_text.dart';
import 'package:barber_app/global_widgets/custom_button/custom_button.dart';
import 'package:barber_app/global_widgets/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:barber_app/utils/app_strings/app_strings.dart';
import 'package:barber_app/utils/app_images/app_images.dart';
import '../view_models/booking_status_controller.dart';
import '../widgets/detail_row.dart';
import '../widgets/status_timeline.dart';

class BookingStatusScreen extends StatelessWidget {
  const BookingStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingStatusController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.bookingStatus,
        leftIcon: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: AppColors.red));
        }

        final booking = controller.booking.value;
        if (booking.isEmpty) {
          return Center(
            child: CustomText(
              text: "No booking details found",
              fontSize: 16.sp,
              color: AppColors.gery2,
            ),
          );
        }

        final service = booking['serviceId'] ?? {};
        final business = booking['businessId'] ?? {};
        final provider = booking['serviceProviderId'] ?? {};
        
        String serviceImage = "";
        if (service['serviceImages'] != null && service['serviceImages'].isNotEmpty) {
          serviceImage = controller.buildImageUrl(service['serviceImages'][0]);
        } else if (business['image'] != null) {
          serviceImage = controller.buildImageUrl(business['image']);
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 16.h),

              // Status Timeline
              StatusTimeline(),

              SizedBox(height: 32.h),

              // Main Card
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.greyShade.withAlpha(20),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Top Image with Banner
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(24.r)),
                          child: serviceImage.isNotEmpty 
                            ? Image.network(
                                serviceImage,
                                height: 250.h,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : Image.asset(
                                AppImages.elegantHairSalon,
                                height: 250.h,
                                width: double.infinity,
                                fit: BoxFit.fitWidth,
                              ),
                        ),
                        Positioned(
                          top: 16.h,
                          right: 16.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: AppColors.red,
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: CustomText(
                              text: (booking['status'] ?? "pending").toString().toUpperCase() == "PENDING" 
                                  ? "PENDING APPROVAL" 
                                  : "APPROVED",
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Content Area
                    Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: service['serviceName'] ?? "Service",
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.black_03,
                          ),
                          SizedBox(height: 4.h),
                          CustomText(
                            text: service['serviceType'] ?? "",
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.greyShade,
                          ),
                          SizedBox(height: 16.h),
                          Divider(color: AppColors.gery2.withAlpha(30)),
                          SizedBox(height: 16.h),

                          // Provider Info
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 30.r,
                                backgroundImage: business['image'] != null 
                                  ? NetworkImage(controller.buildImageUrl(business['image']))
                                  : AssetImage(AppImages.imgPng) as ImageProvider,
                              ),
                              SizedBox(width: 12.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: business['shopOrBusinessName'] ?? provider['userName'] ?? "Provider",
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black_03,
                                  ),
                                  SizedBox(height: 5.h),
                                  Row(
                                    children: [
                                      Icon(Icons.star,
                                          color: Colors.amber, size: 20.sp),
                                      SizedBox(width: 4.w),
                                      CustomText(
                                        text: "${business['avgRating'] ?? 0} (${business['totalReviews'] ?? 0} reviews)",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.gery2,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),

                          // Details Icons
                          DetailRow(
                              icon: Icons.calendar_month_outlined,
                              text: controller.formatBookingDate(booking['bookingDate'])),
                          SizedBox(height: 12.h),
                          DetailRow(
                              icon: Icons.access_time,
                              text: "${booking['from']} - ${booking['to']}"),
                          SizedBox(height: 12.h),
                          DetailRow(
                              icon: Icons.location_on_outlined,
                              text: business['location'] ?? "No Location"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              // Cancel Button
              CustomButton(
                title: controller.isCancelling.value ? "Processing..." : AppStrings.cancelRequest,
                fillColor: AppColors.red,
                textColor: AppColors.white,
                borderRadius: 24.r,
                onTap: () {
                  if (!controller.isCancelling.value && !controller.isNavigating.value) {
                    controller.cancelRequest();
                  }
                },
              ),
              SizedBox(height: 16.h),

              // Book Another Service Button
              CustomButton(
                title: controller.isNavigating.value ? "Processing..." : "Book Another Service",
                fillColor: AppColors.white,
                textColor: AppColors.red,
                borderRadius: 24.r,
                onTap: () async {
                  if (!controller.isCancelling.value && !controller.isNavigating.value) {
                    controller.isNavigating.value = true;
                    await Future.delayed(const Duration(milliseconds: 500));
                    controller.backToHome();
                  }
                },
              ),
              SizedBox(height: 50.h),
            ],
          ),
        );
      }),
    );

  }
}
