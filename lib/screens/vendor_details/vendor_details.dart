import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:multi_dropdown/models/value_item.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/custom_items_cubits/loading_cubit/loading_cubit.dart';
import 'package:sislimoda_admin_dashboard/components/custom_multiselect.dart';
import 'package:sislimoda_admin_dashboard/components/custom_network_image.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/components/side_bar.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor_details/vendor_details_data.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor_details/widgets/statistics.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor_details/widgets/vendor_orders.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor_details/widgets/vendor_products.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';
import 'package:sislimoda_admin_dashboard/utility/image_path.dart';

@RoutePage()
class VendorDetails extends StatefulWidget {
  const VendorDetails({super.key, @pathParam required this.vendorId});
  final String vendorId;
  @override
  State<VendorDetails> createState() => _VendorDetailsState();
}

class _VendorDetailsState extends State<VendorDetails> with VendorDetailsData {
  @override
  void initState() {
    // TODO: implement initState
    getVendor(vendorId: widget.vendorId);
    getVendorsProducts(vendorId: widget.vendorId);
    getVendorsOrders(vendorId: widget.vendorId);
    getVendorStatus();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Screen(
      loadingCubit: loading,
      child: Scaffold(
          appBar: AppBarCustom(
            ctx: context,
          ),
          body: Container(
            padding: const EdgeInsets.only(left: 34, right: 34),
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
                          LocaleKeys.clientManagement.tr(),
                          style: AppFonts.apptextStyle.copyWith(
                              color: AppColors.black,
                              fontWeight: FontWeight.w700,
                              fontSize: context.isMobile ? 14.spMin : 22),
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        Text(
                          LocaleKeys.clientManagementHint.tr(),
                          style: AppFonts.apptextStyle.copyWith(
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                              fontSize: context.isMobile ? 12.spMin : 16),
                        ),
                      ],
                    ),
                    Spacer(),
                    IconButton(
                        onPressed: () {
                          context.router.back();
                        },
                        icon: Icon(Icons.arrow_forward))
                  ],
                ),
                SizedBox(
                  height: 25.h,
                ),
                GenericBuilder(
                    genericCubit: vendorCubit,
                    builder: (vendor) {
                      return Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 200,
                                height: 200,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(15)),
                                child: CustomNetworkImage(
                                    link: vendor.baner?.fullLink ?? '',
                                    height: 250,
                                    width: 250),
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              SizedBox(
                                height: 200,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      isArabic
                                          ? (vendor.name ?? '')
                                          : (vendor.nameEn ?? ''),
                                      style: AppFonts.apptextStyle.copyWith(
                                          color: AppColors.black,
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700),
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
                                          vendor.owner?.phoneNumer ??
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
                                        Text(
                                          vendor.owner?.userName ?? '',
                                          maxLines: 1,
                                          style: AppFonts.apptextStyle.copyWith(
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 16,
                                    ),
                                    GenericBuilder(
                                        genericCubit: statusCubit,
                                        builder: (status) {
                                          return SizedBox(
                                            width: 300,
                                            child: CustomMultiSelect(
                                                isSingle: true,
                                                selectedItems: [
                                                  ValueItem(
                                                      label: vendor.vendorStatus
                                                              ?.nameAr ??
                                                          '',
                                                      value: vendor
                                                          .vendorStatus?.id)
                                                ],
                                                hint: '',
                                                items: status,
                                                onChange:
                                                    (List<ValueItem> options) {
                                                  if (options.isNotEmpty) {
                                                    changeVendorStatus(
                                                        vendorId:
                                                            widget.vendorId,
                                                        selectedValue: options
                                                            .first.value);
                                                  }
                                                }),
                                          );
                                        })
                                    // Row(
                                    //   children: [
                                    //     SizedBox(
                                    //       width: 4,
                                    //     ),
                                    //     CircleAvatar(
                                    //       radius: 6,
                                    //       backgroundColor: Color(int.parse(
                                    //           '0xff${vendor.vendorStatus?.color?.substring(1)}')),
                                    //     ),
                                    //     SizedBox(
                                    //       width: 16,
                                    //     ),
                                    //     Text(
                                    //       isArabic
                                    //           ? vendor.vendorStatus?.nameAr ??
                                    //               ''
                                    //           : vendor.vendorStatus?.nameEn ??
                                    //               '',
                                    //       maxLines: 5,
                                    //       style: AppFonts.apptextStyle.copyWith(
                                    //           color: Colors.black,
                                    //           fontSize: 14,
                                    //           fontWeight: FontWeight.w400),
                                    //     ),
                                    //   ],
                                    // ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Container(
                            height: .55.sh,
                            width: double.infinity,
                            clipBehavior: Clip.antiAlias,
                            // padding: EdgeInsets.all(10),
                            margin:
                                EdgeInsets.only(left: 5, right: 5, bottom: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // const SizedBox(
                                //   height: 20,
                                // ),
                                // Row(
                                //   children: [
                                //     const SizedBox(
                                //       width: 30,
                                //     ),
                                //     Text(
                                //       isArabic ? 'لوحه التحكم' : 'Leaderboard',
                                //       textAlign: TextAlign.center,
                                //       style: AppFonts.apptextStyle.copyWith(
                                //           color: Colors.black,
                                //           fontSize: 18,
                                //           fontWeight: FontWeight.w600),
                                //     ),
                                //     const SizedBox(
                                //       width: 16,
                                //     ),
                                //   ],
                                // ),
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  height: .48.sh,
                                  padding: EdgeInsets.only(left: 10, right: 10),
                                  child: DefaultTabController(
                                      length: 2,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TabBar(
                                            dividerColor: Colors.transparent,
                                            indicatorPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 6, horizontal: 0),
                                            tabAlignment: TabAlignment.start,
                                            isScrollable: true,
                                            indicatorSize:
                                                TabBarIndicatorSize.tab,
                                            indicator: BoxDecoration(
                                                color: const Color(0xffEBF4FF),
                                                borderRadius:
                                                    BorderRadius.circular(6)),
                                            labelStyle: AppFonts.apptextStyle
                                                .copyWith(
                                                    color: Color(0xff003B7E),
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.w600),
                                            unselectedLabelStyle:
                                                AppFonts.apptextStyle.copyWith(
                                                    color: Color(0xff556377),
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w400),
                                            tabs: [
                                              Tab(
                                                text: isArabic
                                                    ? 'طلبات البائع'
                                                    : 'Vendors order',
                                              ),
                                              Tab(
                                                text: isArabic
                                                    ? 'منتجات البائع'
                                                    : 'Vendor product',
                                              ),
                                              // Tab(
                                              //   text: isArabic
                                              //       ? 'الإحصائيات'
                                              //       : 'Statistics',
                                              // )
                                            ],
                                          ),
                                          Expanded(
                                            child: TabBarView(
                                              children: [
                                                GenericBuilder(
                                                    genericCubit:
                                                        vendorOrdersCubit,
                                                    builder: (orders) {
                                                      return VendorOrders(
                                                        orders: orders,
                                                      );
                                                    }),
                                                GenericBuilder(
                                                    genericCubit:
                                                        vendorProductsCubit,
                                                    builder: (products) {
                                                      return VendorProducts(
                                                        products: products,
                                                      );
                                                    }),
                                                // Statistics(dataSource: [],)
                                              ],
                                            ),
                                          )
                                        ],
                                      )),
                                ),
                              ],
                            ),
                          )
                        ],
                      );
                    })
              ],
            ),
          )),
    );
  }
}
