import 'package:auto_route/auto_route.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/alert/custom_alert_message.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/cubits/products_cubit/products_cubit.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/models/product/product_model.dart';
import 'package:sislimoda_admin_dashboard/screens/products/product_data.dart';
import 'package:sislimoda_admin_dashboard/screens/products/widgets/product_item.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';

@RoutePage()
class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> with ProductData {
  @override
  void initState() {
    // TODO: implement initState
    // getProducts();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Screen(
      loadingCubit: BlocProvider.of<ProductsCubit>(context).loading,
      child: Scaffold(
          appBar: AppBarCustom(
            ctx: context,
            search: search,
          ),
          body: context.isMobile
              ? mobileDesign()
              : Container(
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
                                LocaleKeys.productsManagement.tr(),
                                style: AppFonts.apptextStyle.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 22.spMin),
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                              Text(
                                LocaleKeys.productsManagementHint.tr(),
                                style: AppFonts.apptextStyle.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.spMin),
                              )
                            ],
                          ),
                          const Spacer(),
                          SizedBox(
                            width: 10.w,
                          ),
                          // SizedBox(
                          //   width: 150,
                          //   height: 40,
                          //   child: AppButton(
                          //     onPress: () {
                          //       isAddProductsCubit.update(
                          //           data: !isAddProductsCubit
                          //               .state.data!);
                          //     },
                          //     title: LocaleKeys.addProduct.tr(),
                          //     titleFontColor: AppColors.black,
                          //     titleFontSize: 15,
                          //     fontWeight: FontWeight.w700,
                          //   ),
                          // )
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
                                  LocaleKeys.products.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.spMin),
                                ),
                              ],
                            ),
                            BlocBuilder<ProductsCubit, ProductsState>(
                              builder: (context, state) {
                                return Expanded(
                                  child: DataTable2(
                                    empty: Center(
                                      child: Text(
                                        isArabic
                                            ? 'لا يوجد منتجات'
                                            : 'No products found',
                                        style: AppFonts.apptextStyle.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16.spMin),
                                      ),
                                    ),
                                    dividerThickness: 0,
                                    columns: [
                                      // DataColumn2(
                                      //   label: AppCheckbox(label: Text('')),
                                      //   fixedWidth: 60,
                                      // ),
                                      DataColumn2(
                                        label: Text(
                                          LocaleKeys.id.tr(),
                                          style: AppFonts.apptextStyle.copyWith(
                                              fontSize: 16.spMin,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryFontColor),
                                        ),
                                        fixedWidth:
                                            context.isDesktop ? 200.w : 150.w,
                                        size: ColumnSize.L,
                                      ),
                                      DataColumn2(
                                        label: Text(
                                          LocaleKeys.productName.tr(),
                                          style: AppFonts.apptextStyle.copyWith(
                                              fontSize: 16.spMin,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryFontColor),
                                        ),
                                        fixedWidth:
                                            context.isDesktop ? 300.w : 250.w,
                                        size: ColumnSize.L,
                                      ),
                                      // DataColumn2(
                                      //   label: Text(
                                      //     LocaleKeys.stock.tr(),
                                      //     style: AppFonts
                                      //         .apptextStyle
                                      //         .copyWith(
                                      //             fontSize: 16,
                                      //             fontWeight:
                                      //                 FontWeight
                                      //                     .w400,
                                      //             color: AppColors
                                      //                 .secondaryFontColor),
                                      //   ),
                                      //   size: ColumnSize.L,
                                      // ),
                                      DataColumn2(
                                        label: Text(
                                          LocaleKeys.price.tr(),
                                          style: AppFonts.apptextStyle.copyWith(
                                              fontSize: 16.spMin,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryFontColor),
                                        ),
                                        size: ColumnSize.L,
                                      ),
                                      DataColumn2(
                                        label: Text(
                                          LocaleKeys.soldNumber.tr(),
                                          style: AppFonts.apptextStyle.copyWith(
                                              fontSize: 16.spMin,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryFontColor),
                                        ),
                                        size: ColumnSize.L,
                                      ),
                                      DataColumn2(
                                        label: Text(
                                          '',
                                          style: AppFonts.apptextStyle.copyWith(
                                              fontSize: 16.spMin,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  AppColors.secondaryFontColor),
                                        ),
                                        size: ColumnSize.L,
                                      ),
                                    ],
                                    rows: state is ProductsLoaded
                                        ? state.products
                                            .map(
                                              (e) => DataRow2(
                                                cells: [
                                                  DataCell(Text(
                                                    e.id?.substring(0, 5) ?? '',
                                                    maxLines: 2,
                                                    style: AppFonts.apptextStyle
                                                        .copyWith(
                                                            fontSize: 16.spMin,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .secondaryFontColor),
                                                  )),
                                                  DataCell(Text(
                                                    isArabic
                                                        ? (e.name ?? '')
                                                        : (e.nameEn ?? ''),
                                                    style: AppFonts.apptextStyle
                                                        .copyWith(
                                                            fontSize: 16.spMin,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .secondaryFontColor),
                                                  )),
                                                  // DataCell(Text(
                                                  //   e.V ?? '',
                                                  //   style: AppFonts
                                                  //       .apptextStyle
                                                  //       .copyWith(
                                                  //           fontSize:
                                                  //               16,
                                                  //           fontWeight:
                                                  //               FontWeight
                                                  //                   .w400,
                                                  //           color: AppColors
                                                  //               .secondaryFontColor),
                                                  // )),
                                                  DataCell(Text(
                                                    e.valueToDisplayAfterDiscount ??
                                                        '',
                                                    style: AppFonts.apptextStyle
                                                        .copyWith(
                                                            fontSize: 16.spMin,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .secondaryFontColor),
                                                  )),
                                                  DataCell(Text(
                                                    e.amount ?? '',
                                                    style: AppFonts.apptextStyle
                                                        .copyWith(
                                                            fontSize: 16.spMin,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .secondaryFontColor),
                                                  )),
                                                  DataCell(
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            showProductDetails(
                                                                isAdmin: true,
                                                                context:
                                                                    context,
                                                                product: e);
                                                          },
                                                          child: Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        21.w,
                                                                    vertical:
                                                                        8.h),
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.r),
                                                              border: Border.all(
                                                                  color: AppColors
                                                                      .mainColor),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                LocaleKeys
                                                                    .productsDetails
                                                                    .tr(),
                                                                style: AppFonts.apptextStyle.copyWith(
                                                                    fontSize: 14
                                                                        .spMin,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                    color: AppColors
                                                                        .mainColor),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                            .toList()
                                        : [],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      )),
                      SizedBox(
                        height: 10.h,
                      ),
                      SizedBox(
                        height: 10.h,
                      )
                    ],
                  ),
                )),
    );
  }

  Widget mobileDesign() {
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
                    LocaleKeys.productsManagement.tr(),
                    style: AppFonts.apptextStyle.copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.spMin),
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  SizedBox(
                    width: .5.sw,
                    child: Text(
                      LocaleKeys.productsManagementHint.tr(),
                      style: AppFonts.apptextStyle.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.spMin),
                    ),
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
              //     onPress: () {
              //       setState(() {
              //         isDetailed = !isDetailed;
              //       });
              //     },
              //     title: isDetailed
              //         ? LocaleKeys.products.tr()
              //         : LocaleKeys.productsDetails.tr(),
              //     titleFontColor: AppColors.black,
              //     titleFontSize: 15,
              //     fontWeight: FontWeight.w700,
              //   ),
              // ),
              // SizedBox(
              //   width: 10.w,
              // ),
              // SizedBox(
              //   width: 150,
              //   height: 40,
              //   child: AppButton(
              //     onPress: () {
              //       isAddProductsCubit.update(
              //           data: !isAddProductsCubit.state.data!);
              //     },
              //     title: LocaleKeys.addProduct.tr(),
              //     titleFontColor: AppColors.black,
              //     titleFontSize: 15,
              //     fontWeight: FontWeight.w700,
              //   ),
              // )
            ],
          ),
          SizedBox(
            height: 25.h,
          ),
          Expanded(
              child: GenericBuilder<List<ProductModel>>(
            genericCubit: productsCubit,
            builder: (products) {
              return GridView.builder(
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent:
                          336.w, // Responsive maxCrossAxisExtent
                      mainAxisExtent: 400.h,
                      crossAxisSpacing: 16.w, // Responsive crossAxisSpacing
                      mainAxisSpacing: 16.h), // Responsive mainAxisSpacing
                  itemBuilder: (context, index) {
                    return ProductItem(
                      product: products[index],
                      delete: () {
                        CustomAlert.showConfirmDialogue(
                            confirmDone: () {
                              deleteProduct(
                                  product: products[index], index: index);
                            },
                            message: LocaleKeys.confirmDeleteCategory.tr(),
                            context: context);
                      },
                    );
                  });
            },
          ))
        ],
      ),
    );
  }
}
