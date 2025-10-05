import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pagination/flutter_pagination.dart';
import 'package:flutter_pagination/widgets/button_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/alert/custom_alert_message.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/button/button.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/no_result_found.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/models/brands/brand_model.dart';
import 'package:sislimoda_admin_dashboard/screens/brands/brands_data.dart';
import 'package:sislimoda_admin_dashboard/screens/brands/widgets/brand_item.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';

@RoutePage()
class BrandsScreen extends StatefulWidget {
  const BrandsScreen({super.key});

  @override
  State<BrandsScreen> createState() => _BrandsScreenState();
}

class _BrandsScreenState extends State<BrandsScreen> with BrandsData {
  @override
  void initState() {
    // TODO: implement initState
    getBrands();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        ctx: context,
        search: search,
      ),
      body: Container(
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
                      LocaleKeys.brandManagement.tr(),
                      style: AppFonts.apptextStyle.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w700,
                          fontSize: context.isMobile ? 14.spMin : 22),
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    SizedBox(
                      width: .4.sw,
                      child: Text(
                        LocaleKeys.brandManagementHint.tr(),
                        style: AppFonts.apptextStyle.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: context.isMobile ? 12.spMin : 16),
                      ),
                    )
                  ],
                ),
                Spacer(),
                SizedBox(
                  width: context.isMobile ? 100.spMin : 247,
                  height: context.isMobile ? 35.h : 40,
                  child: AppButton(
                    title: LocaleKeys.addBrand.tr(),
                    titleFontColor: AppColors.black,
                    onPress: addBrand,
                    titleFontSize: context.isMobile ? 11.spMin : 16,
                    fontWeight: FontWeight.w700,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 25.h,
            ),
            Expanded(
                child: Screen(
              loadingCubit: loading,
              child: GenericBuilder<List<BrandModel>>(
                genericCubit: brandsCubit,
                builder: (brands) {
                  return brands.isNotEmpty
                      ? GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithMaxCrossAxisExtent(
                                  crossAxisSpacing: 24,
                                  mainAxisSpacing: 24,
                                  maxCrossAxisExtent: 243,
                                  mainAxisExtent: 140),
                          itemCount: brands.length,
                          itemBuilder: (context, index) {
                            return BrandItem(
                              brand: brands[index],
                              update: () {
                                updateBrand(updateBrand: brands[index]);
                              },
                              delete: () {
                                CustomAlert.showConfirmDialogue(
                                    confirmDone: () {
                                      deleteBrand(
                                          brandModel: brands[index],
                                          index: index);
                                    },
                                    message: LocaleKeys
                                        .areYouSureWantToDeleteBrand
                                        .tr(),
                                    context: context);
                              },
                            );
                          },
                        )
                      : SizedBox(
                          width: 1.sw,
                          child: Center(
                              child: NoResultFound(
                            title: LocaleKeys.noBrandsFound.tr(),
                          )));
                },
              ),
            )),
            GenericBuilder<List<BrandModel>>(
                genericCubit: brandsCubit,
                builder: (offers) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Pagination(
                        currentPage: page,
                        totalPage: totalPages,
                        show: totalPages > 10 ? 10 : totalPages - 1,
                        useSkipAndPrevButtons: true,
                        nextButtonStyles: PaginateSkipButton(
                            buttonBackgroundColor: Colors.transparent,
                            icon: Icon(
                              Icons.arrow_forward_ios,
                              size: 15,
                            )),
                        prevButtonStyles: PaginateSkipButton(
                            buttonBackgroundColor: Colors.transparent,
                            icon: Icon(
                              Icons.arrow_back_ios,
                              size: 15,
                            )),
                        paginateButtonStyles: PaginateButtonStyles(
                            paginateButtonBorderRadius:
                                BorderRadius.circular(8),
                            activeBackgroundColor: Colors.blue.withOpacity(.1),
                            activeTextStyle: AppFonts.apptextStyle
                                .copyWith(color: Colors.black, fontSize: 12),
                            backgroundColor: Colors.transparent,
                            textStyle: AppFonts.apptextStyle
                                .copyWith(color: Colors.black, fontSize: 12)),
                        onPageChange: (int number) async {
                          page = number;
                          await getBrands();
                          setState(() {});
                        },
                      ),
                    ],
                  );
                }),
          ],
        ),
      ),
    );
  }
}
