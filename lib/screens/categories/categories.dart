import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pagination/flutter_pagination.dart';
import 'package:flutter_pagination/widgets/button_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/alert/custom_alert_message.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/button/button.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/no_result_found.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/cubits/categories_cubit/categories_cubit.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/models/categories/category_model.dart';
import 'package:sislimoda_admin_dashboard/screens/categories/categories_data.dart';
import 'package:sislimoda_admin_dashboard/screens/categories/widgets/add_category.dart';
import 'package:sislimoda_admin_dashboard/screens/categories/widgets/category_item.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';

@RoutePage()
class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> with CategoriesData {
  @override
  void initState() {
    // TODO: implement initState
    getCategories();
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
                      LocaleKeys.categoryManagement.tr(),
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
                        LocaleKeys.categoryManagementHint.tr(),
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
                  width: context.isMobile ? 80.spMin : 247,
                  height: context.isMobile ? 35.h : 40,
                  child: AppButton(
                    title: LocaleKeys.addCategory.tr(),
                    onPress: () {
                      addCategory();
                    },
                    titleFontColor: Colors.white,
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
              loadingCubit: BlocProvider.of<CategoriesCubit>(context).loading,
              child: BlocBuilder<CategoriesCubit, CategoriesState>(
                builder: (context, state) {
                  if (state is CategoriesLoaded) {
                    return state.categories.isNotEmpty
                        ? GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                    crossAxisSpacing: 24,
                                    mainAxisSpacing: 24,
                                    maxCrossAxisExtent: 350,
                                    mainAxisExtent: 230),
                            itemCount: state.categories.length,
                            itemBuilder: (context, index) {
                              return CategoryItem(
                                categoryItem: state.categories[index],
                                delete: () {
                                  CustomAlert.showConfirmDialogue(
                                      confirmDone: () async {
                                        BlocProvider.of<CategoriesCubit>(
                                                context)
                                            .loading
                                            .show;
                                        await deleteCategory(
                                            category: state.categories[index],
                                            index: index);
                                        BlocProvider.of<CategoriesCubit>(
                                                context)
                                            .getCategories();
                                        BlocProvider.of<CategoriesCubit>(
                                                context)
                                            .loading
                                            .hide;
                                      },
                                      message:
                                          LocaleKeys.confirmDeleteCategory.tr(),
                                      context: context);
                                },
                                update: () {
                                  updateCategory(
                                      updateCategory: state.categories[index]);
                                },
                              );
                            },
                          )
                        : SizedBox(
                            width: 1.sw,
                            child: Center(
                                child: NoResultFound(
                              title: LocaleKeys.noCategoriesFound.tr(),
                            )));
                  }
                  return SizedBox();
                },
              ),
            )),
            // GenericBuilder<List<CategoryModel>>(
            //     genericCubit: categoriesCubit,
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
            //                 activeBackgroundColor: Colors.blue.withOpacity(.1),
            //                 activeTextStyle: AppFonts.apptextStyle
            //                     .copyWith(color: Colors.black, fontSize: 12),
            //                 backgroundColor: Colors.transparent,
            //                 textStyle: AppFonts.apptextStyle
            //                     .copyWith(color: Colors.black, fontSize: 12)),
            //             onPageChange: (int number) async {
            //               page = number;
            //               await getCategories();
            //               setState(() {});
            //             },
            //           ),
            //         ],
            //       );
            //     }),
          ],
        ),
      ),
    );
  }


}
