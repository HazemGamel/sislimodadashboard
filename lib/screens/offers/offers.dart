import 'package:auto_route/annotations.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sislimoda_admin_dashboard/components/alert/custom_alert_message.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/button/button.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/models/offers/get_offers_pagination_model.dart';
import 'package:sislimoda_admin_dashboard/screens/offers/offers_data.dart'; // Re-adding this import
import 'package:sislimoda_admin_dashboard/services/app_services.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';
import 'package:sislimoda_admin_dashboard/utility/image_path.dart';

@RoutePage()
class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> with OffersData {
  @override
  void initState() {
    // TODO: implement initState
    getAllOffers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarCustom(
          ctx: context,
          search: search,
        ),
        body: context.isMobile ? mobileDesing() : webDesing());
  }

  Widget webDesing() {
    return Screen(
      loadingCubit: loading,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 34.w),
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
                      LocaleKeys.offersManagement.tr(),
                      style: AppFonts.apptextStyle.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w700,
                          fontSize: 22.spMin),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    Text(
                      LocaleKeys.offersManagementHint.tr(),
                      style: AppFonts.apptextStyle.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 16.spMin),
                    )
                  ],
                ),
                const Spacer(),
                // SizedBox(
                //   width: 150,
                //   height: 40,
                //   child: AppButton(
                //     backgroundColor: Colors.white,
                //     borderColor: AppColors.mainColor,
                //     onPress: () {},
                //     title: LocaleKeys.productsDetails.tr(),
                //     titleFontColor: AppColors.black,
                //     titleFontSize: 15,
                //     fontWeight: FontWeight.w700,
                //   ),
                // ),
                // SizedBox(
                //   width: 10.w,
                // ),
                SizedBox(
                  width: 150.w,
                  height: 40.h,
                  child: AppButton(
                    onPress: addOffer,
                    title: LocaleKeys.addOffer.tr(),
                    titleFontColor: Colors.white,
                    titleFontSize: 15.spMin,
                    fontWeight: FontWeight.w700,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 25.h,
            ),
            Expanded(
                child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 16.h,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 24.w,
                      ),
                      Text(
                        LocaleKeys.offers.tr(),
                        style: AppFonts.apptextStyle.copyWith(
                            fontWeight: FontWeight.w600, fontSize: 16.spMin),
                      ),
                    ],
                  ),
                  GenericBuilder<List<OfferModel>>(
                      genericCubit: offersCubit,
                      builder: (offers) {
                        return Expanded(
                          child: DataTable2(
                            dividerThickness: 0,
                            columns: [
                              // DataColumn2(
                              //   label: AppCheckbox(label: Text('')),
                              //   fixedWidth: 60,
                              // ),
                              // DataColumn2(
                              //   label: Text(
                              //     LocaleKeys.offerImage.tr(),
                              //     style: AppFonts.apptextStyle.copyWith(
                              //         fontSize: 16,
                              //         fontWeight: FontWeight.w400,
                              //         color: AppColors.secondaryFontColor),
                              //   ),
                              //   size: ColumnSize.L,
                              // ),
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.offerName.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.L,
                              ),
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.duration.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 15.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.L,
                              ),
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.discountAmount.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.L,
                              ),
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.salesAmount.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.L,
                              ),
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.status.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.L,
                              ),
                              DataColumn2(
                                label: Text(
                                  '',
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.L,
                              ),
                            ],
                            rows: offers.isNotEmpty
                                ? offers.map((element) {
                                    return DataRow2(cells: [
                                      // DataCell(Container(
                                      //   clipBehavior: Clip.antiAlias,
                                      //   decoration: BoxDecoration(
                                      //       borderRadius:
                                      //           BorderRadius.circular(10)),
                                      //   child: Image.asset(
                                      //     'asset/images/hair.png',
                                      //     fit: BoxFit.cover,
                                      //     width: double.infinity,
                                      //   ),
                                      // )),
                                      DataCell(
                                        Text(
                                          element.title ?? '',
                                          maxLines: 2,
                                          style: AppFonts.apptextStyle.copyWith(
                                              fontSize: 14.spMin,
                                              height: 1.6,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryFontColor),
                                        ),
                                      ),
                                      DataCell(Text(
                                        '${element.endDate?.getDateFormated} ${LocaleKeys.day.tr()}',
                                        style: AppFonts.apptextStyle.copyWith(
                                            fontSize: 16.spMin,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                AppColors.secondaryFontColor),
                                      )),
                                      DataCell(Text(
                                        '${element.amount}%',
                                        style: AppFonts.apptextStyle.copyWith(
                                            fontSize: 16.spMin,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                AppColors.secondaryFontColor),
                                      )),
                                      DataCell(Text(
                                        (element.amount ?? '0').toString(),
                                        style: AppFonts.apptextStyle.copyWith(
                                            fontSize: 16.spMin,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                AppColors.secondaryFontColor),
                                      )),
                                      DataCell(Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                                color: DateTime.now().isBefore(
                                                        DateFormat('yyyy-MM-dd')
                                                            .parse(element
                                                                    .endDate ??
                                                                ''))
                                                    ? AppColors.error
                                                        .withOpacity(.5)
                                                    : Colors.green,
                                                borderRadius:
                                                    BorderRadius.circular(8.r)),
                                            padding: EdgeInsets.symmetric(
                                                vertical: 10.h),
                                            child: Center(
                                              child: Text(
                                                !(element.isActive ?? false)
                                                    ? isArabic
                                                        ? 'معطل'
                                                        : 'Freezed'
                                                    : isArabic
                                                        ? 'فعال'
                                                        : 'Active',
                                                style: AppFonts.apptextStyle
                                                    .copyWith(
                                                        fontSize: 14.spMin,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AppColors.black),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )),
                                      DataCell(
                                        PopupMenuButton(
                                            position: PopupMenuPosition.under,
                                            color: Colors.white,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        15.r)),
                                            constraints: BoxConstraints(
                                                minWidth: context.isDesktop
                                                    ? 220.w
                                                    : (context.isTablet
                                                        ? 200.w
                                                        : 180
                                                            .w)), // Responsive minWidth
                                            itemBuilder: (context) {
                                              return [
                                                PopupMenuItem(
                                                    height: 35
                                                        .h, // Responsive height
                                                    onTap: () {
                                                      updateOffer(
                                                          offer: element);
                                                    },
                                                    child: Row(
                                                      children: [
                                                        SvgPicture.asset(
                                                          AppImages.update,
                                                          width: 20
                                                              .w, // Responsive width
                                                          height: 20
                                                              .h, // Responsive height
                                                        ),
                                                        SizedBox(
                                                          width: 10.w,
                                                        ),
                                                        Text(
                                                          LocaleKeys.updateOffer
                                                              .tr(),
                                                          style: AppFonts
                                                              .apptextStyle
                                                              .copyWith(
                                                                  color:
                                                                      AppColors
                                                                          .black,
                                                                  fontSize: 16
                                                                      .spMin, // Responsive font size
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        ),
                                                      ],
                                                    )),
                                                PopupMenuItem(
                                                    height: 35
                                                        .h, // Responsive height
                                                    onTap: () {
                                                      CustomAlert
                                                          .showConfirmDialogue(
                                                              confirmDone:
                                                                  () async {
                                                                loading.show;
                                                                await AppService.callService(
                                                                    actionType:
                                                                        ActionType
                                                                            .post,
                                                                    apiName:
                                                                        'api/Offers/Delete?Id=${element.id}',
                                                                    body: null);
                                                                getAllOffers();
                                                              },
                                                              message: LocaleKeys
                                                                  .deleteOffer
                                                                  .tr(),
                                                              context: context);
                                                    },
                                                    child: Row(
                                                      children: [
                                                        SvgPicture.asset(
                                                          AppImages.delete,
                                                          width: 20
                                                              .w, // Responsive width
                                                          height: 20
                                                              .h, // Responsive height
                                                        ),
                                                        SizedBox(
                                                          width: 10.w,
                                                        ),
                                                        Text(
                                                          !(element.isActive ??
                                                                  false)
                                                              ? LocaleKeys
                                                                  .unFreeze
                                                                  .tr()
                                                              : LocaleKeys
                                                                  .freeze
                                                                  .tr(),
                                                          style: AppFonts
                                                              .apptextStyle
                                                              .copyWith(
                                                                  color:
                                                                      AppColors
                                                                          .error,
                                                                  fontSize: 16
                                                                      .spMin, // Responsive font size
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        ),
                                                      ],
                                                    )),
                                              ];
                                            },
                                            child: const Icon(
                                              Icons.more_horiz,
                                            )),
                                      ),
                                    ]);
                                  }).toList()
                                : [],
                          ),
                        );
                      }),
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }

  Widget mobileDesing() {
    return Screen(
      loadingCubit: loading,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 34.w),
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
                      LocaleKeys.offersManagement.tr(),
                      style: AppFonts.apptextStyle.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w700,
                          fontSize: 14.spMin),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SizedBox(
                      width: .4.sw,
                      child: Text(
                        LocaleKeys.offersManagementHint.tr(),
                        style: AppFonts.apptextStyle.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 12.spMin),
                      ),
                    )
                  ],
                ),
                const Spacer(),
                SizedBox(
                  width: 100.w, // Adjusted for mobile responsiveness
                  height: 35.h, // Adjusted for mobile responsiveness
                  child: AppButton(
                    onPress: addOffer,
                    title: LocaleKeys.addOffer.tr(),
                    titleFontColor: Colors.white,
                    titleFontSize: 11.spMin,
                    fontWeight: FontWeight.w700,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 25.h,
            ),
            Expanded(
                child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 16.h,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 24.w,
                      ),
                      Text(
                        LocaleKeys.offers.tr(),
                        style: AppFonts.apptextStyle.copyWith(
                            fontWeight: FontWeight.w600, fontSize: 16.spMin),
                      ),
                    ],
                  ),
                  // GenericBuilder<GetOffersPaginationModel>(
                  //     genericCubit: offersCubit,
                  //     builder: (offers) {
                  //       return Expanded(
                  //         child: ListView.separated(
                  //             padding: EdgeInsets.all(15),
                  //             itemBuilder: (context, index) {
                  //               return OfferItem(offer: offers.Offer?[index]);
                  //             },
                  //             separatorBuilder: (cotnext, index) {
                  //               return SizedBox(
                  //                 height: 10,
                  //               );
                  //             },
                  //             itemCount: offers.Offer?.length ?? 0),
                  //       );
                  //     }),
                  // GenericBuilder<GetOffersPaginationModel>(
                  //     genericCubit: offersCubit,
                  //     builder: (offers) {
                  //       return Row(
                  //         mainAxisAlignment: MainAxisAlignment.end,
                  //         children: [
                  //           Pagination(
                  //             currentPage: page,
                  //             totalPage: totalPages,
                  //             show: totalPages > 10 ? 10 : totalPages - 1,
                  //             useSkipAndPrevButtons: true,
                  //             nextButtonStyles: PaginateSkipButton(
                  //                 buttonBackgroundColor: Colors.transparent,
                  //                 icon: Icon(
                  //                   Icons.arrow_forward_ios,
                  //                   size: 15,
                  //                 )),
                  //             prevButtonStyles: PaginateSkipButton(
                  //                 buttonBackgroundColor: Colors.transparent,
                  //                 icon: Icon(
                  //                   Icons.arrow_back_ios,
                  //                   size: 15,
                  //                 )),
                  //             paginateButtonStyles: PaginateButtonStyles(
                  //                 paginateButtonBorderRadius:
                  //                     BorderRadius.circular(8),
                  //                 activeBackgroundColor:
                  //                     Colors.blue.withOpacity(.1),
                  //                 activeTextStyle: AppFonts.apptextStyle
                  //                     .copyWith(
                  //                         color: Colors.black, fontSize: 12),
                  //                 backgroundColor: Colors.transparent,
                  //                 textStyle: AppFonts.apptextStyle.copyWith(
                  //                     color: Colors.black, fontSize: 12)),
                  //             onPageChange: (int number) async {
                  //               page = number;
                  //               await getAllOffers();
                  //               setState(() {});
                  //             },
                  //           ),
                  //         ],
                  //       );
                  //     }),
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }
}
