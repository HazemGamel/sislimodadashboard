import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/button/button.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/models/product/product_model.dart';
import 'package:sislimoda_admin_dashboard/screens/coupon_details_screen/coupon_details_data.dart';
import 'package:sislimoda_admin_dashboard/screens/products/widgets/product_item.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';

@RoutePage()
class CouponDetailsScreen extends StatefulWidget {
  const CouponDetailsScreen({super.key, @pathParam required this.couponId});
  final String couponId;
  @override
  State<CouponDetailsScreen> createState() => _CouponDetailsScreenState();
}

class _CouponDetailsScreenState extends State<CouponDetailsScreen>
    with CouponDetailsData {
  @override
  void initState() {
    // TODO: implement initState
    getCoupon(couponId: widget.couponId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        ctx: context,
      ),
      body: GenericBuilder(
          genericCubit: couponCubit,
          builder: (coupon) {
            return Container(
              padding: EdgeInsets.only(left: 34, right: 34),
              width: double.infinity,
              height: 1.sh,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 16.h,
                  ),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isArabic ? 'إدارة الكوبونات' : "Coupons management",
                            style: AppFonts.apptextStyle.copyWith(
                                color: AppColors.black,
                                fontWeight: FontWeight.w700,
                                fontSize: 22),
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          SizedBox(
                            width: .4.sw,
                            child: Text(
                              isArabic
                                  ? 'يمكنك إدارة جميع القسائم'
                                  : "You can manage all coupons",
                              style: AppFonts.apptextStyle.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16),
                            ),
                          )
                        ],
                      ),
                      Spacer(),
                      if (coupon.isActive == false)
                        SizedBox(
                            height: 40,
                            width: 150,
                            child: AppButton(
                              onPress: () =>
                                  activateCoupon(couponId: coupon.id ?? ''),
                              title: isArabic ? "تفعيل" : "Activate",
                              titleFontSize: 18.sp,
                            )),
                      if (coupon.isActive == true)
                        SizedBox(
                            height: 40,
                            width: 150,
                            child: AppButton(
                              onPress: () =>
                                  deActivateCoupon(couponId: coupon.id ?? ''),
                              title: isArabic ? "تعطيل" : "DeActivate",
                              titleFontSize: 18.sp,
                            ))
                    ],
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  Expanded(
                    child: Screen(
                      loadingCubit: loading,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 30.h),
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          children: [
                            Expanded(
                                child: ListView(
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RowData(
                                  title: LocaleKeys.code.tr(),
                                  desc: coupon.code ?? '',
                                ),
                                RowData(
                                  title: isArabic ? "مفعل" : "Active ",
                                  desc: coupon.isActive.toString() ?? '',
                                ),
                                RowData(
                                  title: LocaleKeys.orders.tr(),
                                  desc: coupon.amount.toString() ?? '',
                                ),
                                RowData(
                                  title: LocaleKeys.discountPercent.tr(),
                                  desc: '${coupon.percent ?? ''} %',
                                ),
                                RowData(
                                  title: isArabic
                                      ? "نسبة المشهور"
                                      : "Influencer Percentage",
                                  desc:
                                      '${coupon.influencerPercentage ?? ''} %',
                                ),
                                RowData(
                                  title: isArabic
                                      ? "نسبة المنصة"
                                      : "System Percentage",
                                  desc:
                                      '${(100 - double.parse(coupon.influencerPercentage ?? '0')) ?? ''} %',
                                ),
                                RowData(
                                  title:
                                      isArabic ? 'تاريخ البداية' : "Start Date",
                                  desc: DateFormat('dd / MM / yyyy').format(
                                      DateFormat('dd-MM-yyyy')
                                          .parse(coupon.startDate ?? '')),
                                ),
                                RowData(
                                  title:
                                      isArabic ? 'تاريخ النهاية' : "End Date",
                                  desc: DateFormat('dd / MM / yyyy').format(
                                      DateFormat('dd-MM-yyyy')
                                          .parse(coupon.endDate ?? '')),
                                ),
                                RowData(
                                  title: LocaleKeys.duration.tr(),
                                  desc:
                                      '${DateFormat('dd-MM-yyyy').parse(coupon.endDate ?? '').difference(DateFormat('dd-MM-yyyy').parse(coupon.startDate ?? '')).inDays} ${LocaleKeys.day.tr()}',
                                ),
                                Divider(
                                  thickness: 2,
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                GenericBuilder(
                                  builder: (influencer) {
                                    return Column(
                                      children: [
                                        RowData(
                                          title: isArabic
                                              ? 'المشهور'
                                              : "Influencer",
                                          desc: influencer.name ?? '',
                                        ),
                                        RowData(
                                          title: LocaleKeys.mobileNumber.tr(),
                                          desc:
                                              influencer.user?.phoneNumer ?? '',
                                        ),
                                        RowData(
                                          title: LocaleKeys.email.tr(),
                                          desc: influencer.user?.email ?? '',
                                        ),
                                        RowData(
                                          title: LocaleKeys.adress.tr(),
                                          desc: influencer.user?.address ?? '',
                                        ),
                                        RowData(
                                          title: LocaleKeys.id.tr(),
                                          desc: influencer.idNumber ?? '',
                                        ),
                                        RowData(
                                          title: isArabic
                                              ? 'رقم البنك'
                                              : "Bank number",
                                          desc: influencer.bankAccountNumber ??
                                              '',
                                        ),
                                        RowData(
                                          title: isArabic
                                              ? 'رقم الواتساب'
                                              : "Whatsapp number",
                                          desc:
                                              influencer.whatsappNumber1 ?? '',
                                        ),
                                        RowData(
                                          title: isArabic
                                              ? 'رقم الواتساب'
                                              : "Max Available Products",
                                          desc:
                                              influencer.numberOfProduct ?? '',
                                        ),
                                      ],
                                    );
                                  },
                                  genericCubit: influencerCubit,
                                )
                              ],
                            )),
                            VerticalDivider(
                              thickness: 2,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                                child: GridView.builder(
                                    itemCount: coupon.couponProducts?.length,
                                    gridDelegate:
                                        SliverGridDelegateWithMaxCrossAxisExtent(
                                            mainAxisExtent: 400,
                                            crossAxisSpacing: 20,
                                            maxCrossAxisExtent: .2.sw),
                                    itemBuilder: (context, index) {
                                      return ProductItem(
                                          product: coupon.couponProducts?[index]
                                                  ?.product ??
                                              ProductModel(),
                                          delete: () {});
                                    }))
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                ],
              ),
            );
          }),
    );
  }
}

class RowData extends StatelessWidget {
  const RowData({super.key, required this.title, required this.desc});
  final String title, desc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '$title :',
                style: AppFonts.apptextStyle.copyWith(
                    color: Colors.black,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700),
              ),
            ),
            Expanded(
              child: Text(
                '$desc ',
                style: AppFonts.apptextStyle.copyWith(
                    color: Colors.black,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        )
      ],
    );
  }
}
