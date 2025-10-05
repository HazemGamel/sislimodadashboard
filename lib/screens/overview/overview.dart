import 'package:auto_route/annotations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/models/analysis/get_analysis_model.dart';
import 'package:sislimoda_admin_dashboard/screens/overview/componets/count_item.dart';
import 'package:sislimoda_admin_dashboard/screens/overview/componets/products_data_table.dart';
import 'package:sislimoda_admin_dashboard/screens/overview/overview_data.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';

@RoutePage()
class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> with OverviewData {
  @override
  void initState() {
    // TODO: implement initState
    getAnalysis();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        ctx: context,
      ),
      body: Screen(
        loadingCubit: loading,
        child: GenericBuilder<GetAnalysisModel>(
            genericCubit: analysisCubit,
            builder: (data) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Wrap(
                        spacing: 10.w, // Horizontal spacing
                        runSpacing: 10.h, // Vertical spacing
                        children: [
                          CountItem(
                            title: LocaleKeys.categories.tr(),
                            count: data.totalCategoryAndSubCategory ?? '0',
                          ),
                          CountItem(
                            title: LocaleKeys.clientsCounnt.tr(),
                            count: data.numberOfVendors ?? '0',
                          ),
                          CountItem(
                            title: LocaleKeys.ordersCount.tr(),
                            count: data.totalOrders ?? '0',
                          ),
                          CountItem(
                            title: LocaleKeys.productsCount.tr(),
                            count: data.totalProducts ?? '0',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ProductsDataTable(
                      products: data.topSellingProducts,
                    )
                  ],
                ),
              );
            }),
      ),
    );
  }
}
