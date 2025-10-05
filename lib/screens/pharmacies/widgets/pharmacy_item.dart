import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sislimoda_admin_dashboard/components/custom_network_image.dart';
import 'package:sislimoda_admin_dashboard/components/side_bar.dart';
import 'package:sislimoda_admin_dashboard/models/pharmacy/get_pharmacy_pagination_model.dart';
import 'package:sislimoda_admin_dashboard/routes/auto_route.gr.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';
import 'package:sislimoda_admin_dashboard/utility/image_path.dart';

class PharmacyItem extends StatefulWidget {
  const PharmacyItem(
      {super.key, required this.pharmacy, required this.approvePharmacy});
  final VendorModel? pharmacy;
  final Function approvePharmacy;
  @override
  State<PharmacyItem> createState() => _PharmacyItemState();
}

class _PharmacyItemState extends State<PharmacyItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.router.push(VendorDetails(vendorId: widget.pharmacy?.id ?? ""));
      },
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16), color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: double.infinity,
                height: 150,
                child: CustomNetworkImage(
                  link: '',
                  height: 150,
                  width: 336,
                )),
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          isArabic
                              ? (widget.pharmacy?.name ?? '')
                              : (widget.pharmacy?.nameEn ?? ''),
                          style: AppFonts.apptextStyle.copyWith(
                              color: AppColors.black,
                              fontSize: 22,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.phone),
                      SizedBox(
                        width: 10.w,
                      ),
                      Text(
                        widget.pharmacy?.owner?.phoneNumer ??
                            LocaleKeys.noPhoneNumber.tr(),
                        style: AppFonts.apptextStyle.copyWith(
                            color: AppColors.black,
                            fontSize: 14,
                            height: 1.8,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppImages.email,
                        width: 18,
                        height: 18,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Text(
                          widget.pharmacy?.owner?.userName ?? '',
                          maxLines: 1,
                          style: AppFonts.apptextStyle.copyWith(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 4,
                      ),
                      CircleAvatar(
                        radius: 6,
                        backgroundColor: Color(int.parse(
                            '0xff${widget.pharmacy?.vendorStatus?.color?.substring(1)}')),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Text(
                        isArabic
                            ? widget.pharmacy?.vendorStatus?.nameAr ?? ''
                            : widget.pharmacy?.vendorStatus?.nameEn ?? '',
                        maxLines: 5,
                        style: AppFonts.apptextStyle.copyWith(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w400),
                      ),
                      Spacer(),
                      // if (widget.pharmacy?.isApproved == false)
                      //   PopupMenuButton(
                      //       position: PopupMenuPosition.under,
                      //       color: Colors.white,
                      //       shape: RoundedRectangleBorder(
                      //           borderRadius: BorderRadius.circular(15.r)),
                      //       constraints: BoxConstraints(minWidth: 220.w),
                      //       itemBuilder: (context) {
                      //         return [
                      //           PopupMenuItem(
                      //               height: 35,
                      //               onTap: () {
                      //                 widget.approvePharmacy();
                      //               },
                      //               child: Row(
                      //                 children: [
                      //                   SvgPicture.asset(
                      //                     AppImages.update,
                      //                     width: 20,
                      //                     height: 20,
                      //                   ),
                      //                   SizedBox(
                      //                     width: 10,
                      //                   ),
                      //                   Text(
                      //                     LocaleKeys.approvePharmacy.tr(),
                      //                     style: AppFonts.apptextStyle.copyWith(
                      //                         color: AppColors.black,
                      //                         fontSize: 16,
                      //                         fontWeight: FontWeight.w400),
                      //                   ),
                      //                 ],
                      //               )),
                      //         ];
                      //       },
                      //       child: SvgPicture.asset(AppImages.edit))
                    ],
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
