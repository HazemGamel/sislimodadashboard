import 'package:auto_route/auto_route.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/button/button.dart';
import 'package:sislimoda_admin_dashboard/components/custom_dropdown.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/models/general/item.dart';
import 'package:sislimoda_admin_dashboard/models/orders/get_order_pagination_model.dart';
import 'package:sislimoda_admin_dashboard/routes/auto_route.gr.dart'; // Re-adding this import
import 'package:sislimoda_admin_dashboard/screens/orders/orders_data.dart';
import 'package:sislimoda_admin_dashboard/screens/orders/widgets/order_item.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';

@RoutePage()
class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> with OrdersData {
  @override
  void initState() {
    // TODO: implement initState
    isOrderCubit.update(data: true);
    getAllOrders();
    getAllProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(ctx: context),
      body: context.isMobile ? mobileDesing() : webDesign(),
    );
  }

  Widget webDesign() {
    return Screen(
      loadingCubit: loading,
      child: GenericBuilder<bool>(
          genericCubit: isOrderCubit,
          builder: (isOrder) {
            return Container(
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
                            LocaleKeys.ordersManagement.tr(),
                            style: AppFonts.apptextStyle.copyWith(
                                color: AppColors.black,
                                fontWeight: FontWeight.w700,
                                fontSize: 22.spMin),
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          Text(
                            LocaleKeys.ordersManagementHint.tr(),
                            style: AppFonts.apptextStyle.copyWith(
                                color: AppColors.black,
                                fontWeight: FontWeight.w400,
                                fontSize: 16.spMin),
                          )
                        ],
                      ),
                      const Spacer(),
                      CustomDropdownNew(
                        title: isArabic ? 'الكل' : 'All',
                        items: statusList
                            .map((element) => Item(
                                key: element.id ?? '',
                                value: isArabic
                                    ? (element.nameAr ?? '')
                                    : (element.nameEn ?? '')))
                            .toList(),
                        onSelect: (item) {
                          if (item.key == '0') {
                            ordersCubit.update(data: orders);
                            return;
                          }
                          ordersCubit.update(
                              data: orders.where((element) {
                            return element?.orderStatus?.id == item.key;
                          }).toList());
                        },
                      )
                    ],
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  if (isOrder)
                    GenericBuilder<List<OrderModel?>>(
                        genericCubit: ordersCubit,
                        builder: (ordersData) {
                          return Expanded(
                              child: DataTable2(
                            dividerThickness: 0,
                            columns: [
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.id.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.S,
                              ),
                              // DataColumn2(
                              //     label: Text(
                              //       LocaleKeys.productName.tr(),
                              //       style: AppFonts.apptextStyle.copyWith(
                              //           fontSize: 16,
                              //           fontWeight: FontWeight.w400,
                              //           color: AppColors.secondaryFontColor),
                              //     ),
                              //     size: ColumnSize.L,
                              //     fixedWidth: 250),
                              DataColumn2(
                                  label: Text(
                                    LocaleKeys.clientName.tr(),
                                    style: AppFonts.apptextStyle.copyWith(
                                        fontSize: 16.spMin,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondaryFontColor),
                                  ),
                                  size: ColumnSize.L,
                                  fixedWidth:
                                      context.isDesktop ? 300.w : 200.w),
                              DataColumn2(
                                label: Text(
                                  LocaleKeys.price.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.S,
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
                                  LocaleKeys.status.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize: 16.spMin,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.secondaryFontColor),
                                ),
                                size: ColumnSize.S,
                              ),
                            ],
                            rows: ordersData.map((element) {
                              return DataRow2(cells: [
                                DataCell(
                                  Text(
                                    element?.orderNumber ?? '',
                                    maxLines: 2,
                                    style: AppFonts.apptextStyle.copyWith(
                                        fontSize: 14.spMin,
                                        height: 1.6,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondaryFontColor),
                                  ),
                                ),
                                // DataCell(Text(
                                //   isArabic
                                //       ? (element?.orderProducts?.first?.product
                                //               ?.name ??
                                //           '')
                                //       : (element?.orderProducts?.first?.product
                                //               ?.nameEn ??
                                //           ''),
                                //   style: AppFonts.apptextStyle.copyWith(
                                //       fontSize: 16,
                                //       fontWeight: FontWeight.w400,
                                //       color: AppColors.secondaryFontColor),
                                // )),
                                DataCell(
                                  Text(
                                    '${element?.user?.firstName ?? ''} ${element?.user?.lastName ?? ''}',
                                    style: AppFonts.apptextStyle.copyWith(
                                        fontSize: 16.spMin,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondaryFontColor),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    (element?.finalDisplayPrice ?? '0')
                                        .toString(),
                                    style: AppFonts.apptextStyle.copyWith(
                                        fontSize: 16.spMin,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.secondaryFontColor),
                                  ),
                                ),
                                DataCell(Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 24.w, vertical: 8.h),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                          color: Color(int.parse(
                                              '0xff${element?.orderStatus?.color?.substring(1)}'))),
                                      child: Center(
                                        child: Text(
                                          isArabic
                                              ? (element?.orderStatus?.nameAr ??
                                                  '')
                                              : (element?.orderStatus?.nameEn ??
                                                  ''),
                                          style: AppFonts.apptextStyle.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 12.spMin),
                                        ),
                                      ),
                                    )
                                  ],
                                )),
                                DataCell(AppButton(
                                  title: LocaleKeys.details.tr(),
                                  borderRadius: 8.r,
                                  height: 40.h, // Responsive height
                                  onPress: () {
                                    context.router.push(OrderDetailsRoute(
                                        orderId: element?.id ?? ''));
                                  },
                                )),
                              ]);
                            }).toList(),
                          ));
                        }),
                  // if (isOrder)
                  //   GenericBuilder<GetOrderPaginationModel>(
                  //       genericCubit: ordersCubit,
                  //       builder: (ordersData) {
                  //         return Row(
                  //           children: [
                  //             Spacer(),
                  //             Pagination(
                  //               currentPage: page,
                  //               totalPage: totalPages,
                  //               show: totalPages > 10 ? 10 : totalPages - 1,
                  //               useSkipAndPrevButtons: true,
                  //               nextButtonStyles: PaginateSkipButton(
                  //                   buttonBackgroundColor: Colors.transparent,
                  //                   icon: Icon(
                  //                     Icons.arrow_forward_ios,
                  //                     size: 15,
                  //                   )),
                  //               prevButtonStyles: PaginateSkipButton(
                  //                   buttonBackgroundColor: Colors.transparent,
                  //                   icon: Icon(
                  //                     Icons.arrow_back_ios,
                  //                     size: 15,
                  //                   )),
                  //               paginateButtonStyles: PaginateButtonStyles(
                  //                   paginateButtonBorderRadius:
                  //                       BorderRadius.circular(8),
                  //                   activeBackgroundColor:
                  //                       Colors.blue.withOpacity(.1),
                  //                   activeTextStyle: AppFonts.apptextStyle
                  //                       .copyWith(
                  //                           color: Colors.black, fontSize: 12),
                  //                   backgroundColor: Colors.transparent,
                  //                   textStyle: AppFonts.apptextStyle.copyWith(
                  //                       color: Colors.black, fontSize: 12)),
                  //               onPageChange: (int number) async {
                  //                 page = number;
                  //                 await getAllOrders();
                  //                 setState(() {});
                  //               },
                  //             )
                  //           ],
                  //         );
                  //       }),
                  // if (!isOrder)
                  //   GenericBuilder<GetTicketsPaginationModel>(
                  //       genericCubit: ticketCubit,
                  //       builder: (ticketdata) {
                  //         return ticketdata.tickets?.isEmpty ?? true
                  //             ? Expanded(
                  //                 child: Center(
                  //                     child: NoResultFound(
                  //                 title: isArabic
                  //                     ? 'لا يوجد طلبات تحتاج للمراجعه'
                  //                     : 'No orders need to confirm',
                  //               )))
                  //             : Expanded(
                  //                 child: GridView.builder(
                  //                     itemCount: ticketdata.tickets?.length,
                  //                     gridDelegate:
                  //                         SliverGridDelegateWithMaxCrossAxisExtent(
                  //                             mainAxisSpacing: 15,
                  //                             crossAxisSpacing: 10,
                  //                             mainAxisExtent: 250,
                  //                             maxCrossAxisExtent: .3.sw),
                  //                     itemBuilder: (context, index) {
                  //                       return TicketItem(
                  //                         products: products,
                  //                         width: .3.sw,
                  //                         ticket: ticketdata.tickets?[index],
                  //                       );
                  //                     }));
                  //       }),
                  // if (!isOrder)
                  //   Row(
                  //     children: [
                  //       Spacer(),
                  //       Pagination(
                  //         currentPage: ticketPage,
                  //         totalPage: totalTicketsPage,
                  //         show:
                  //             totalTicketsPage > 10 ? 10 : totalTicketsPage - 1,
                  //         useSkipAndPrevButtons: true,
                  //         nextButtonStyles: PaginateSkipButton(
                  //             buttonBackgroundColor: Colors.transparent,
                  //             icon: Icon(
                  //               Icons.arrow_forward_ios,
                  //               size: 15,
                  //             )),
                  //         prevButtonStyles: PaginateSkipButton(
                  //             buttonBackgroundColor: Colors.transparent,
                  //             icon: Icon(
                  //               Icons.arrow_back_ios,
                  //               size: 15,
                  //             )),
                  //         paginateButtonStyles: PaginateButtonStyles(
                  //             paginateButtonBorderRadius:
                  //                 BorderRadius.circular(8),
                  //             activeBackgroundColor:
                  //                 Colors.blue.withOpacity(.1),
                  //             activeTextStyle: AppFonts.apptextStyle
                  //                 .copyWith(color: Colors.black, fontSize: 12),
                  //             backgroundColor: Colors.transparent,
                  //             textStyle: AppFonts.apptextStyle
                  //                 .copyWith(color: Colors.black, fontSize: 12)),
                  //         onPageChange: (int number) async {
                  //           ticketPage = number;
                  //           await getAllTickets();
                  //           setState(() {});
                  //         },
                  //       ),
                  //     ],
                  //   )
                ],
              ),
            );
          }),
    );
  }

  Widget mobileDesing() {
    return Screen(
      loadingCubit: loading,
      child: GenericBuilder<bool>(
          genericCubit: isOrderCubit,
          builder: (isOrder) {
            return Container(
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
                            LocaleKeys.ordersManagement.tr(),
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
                              LocaleKeys.ordersManagementHint.tr(),
                              style: AppFonts.apptextStyle.copyWith(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.spMin),
                            ),
                          )
                        ],
                      ),
                      const Spacer(),
                      PopupMenuButton(
                          position: PopupMenuPosition.under,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.r)),
                          constraints: BoxConstraints(minWidth: 220.w),
                          itemBuilder: (context) {
                            return [
                              PopupMenuItem(
                                height: 35.h, // Responsive height
                                onTap: () {
                                  isOrderCubit.update(data: true);
                                },
                                child: Text(
                                  LocaleKeys.allOrders.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontSize:
                                          14.spMin), // Responsive font size
                                ),
                              ),
                              PopupMenuItem(
                                  height: 35.h, // Responsive height
                                  onTap: () {
                                    isOrderCubit.update(data: false);
                                  },
                                  child: Text(
                                    LocaleKeys.requestsThatNeedToReReviewed
                                        .tr(),
                                    style: AppFonts.apptextStyle.copyWith(
                                        fontSize:
                                            14.spMin), // Responsive font size
                                  )),
                            ];
                          },
                          child: const Icon(
                            Icons.more_horiz,
                          )),
                    ],
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  if (isOrder)
                    GenericBuilder<List<OrderModel?>>(
                        genericCubit: ordersCubit,
                        builder: (ordersData) {
                          return Expanded(
                              child: ListView.separated(
                                  separatorBuilder: (context, index) {
                                    return SizedBox(
                                      height: 10.h,
                                    );
                                  },
                                  itemCount: ordersData.length,
                                  itemBuilder: (context, index) {
                                    return OrderItem(order: ordersData[index]);
                                  }));
                        }),
                ],
              ),
            );
          }),
    );
  }
}
