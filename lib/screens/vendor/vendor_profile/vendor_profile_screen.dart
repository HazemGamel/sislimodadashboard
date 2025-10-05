import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/custom_network_image.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/components/tab_bar_custom.dart';
import 'package:sislimoda_admin_dashboard/cubits/user_cubit/user_cubit.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor/vendor_profile/vendor_profile_data.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor/vendor_profile/widgets/profile_details.dart';
import 'package:sislimoda_admin_dashboard/screens/vendor/vendor_profile/widgets/store_data.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';

@RoutePage()
class VendorProfileScreen extends StatefulWidget {
  const VendorProfileScreen({super.key});

  @override
  State<VendorProfileScreen> createState() => _VendorProfileScreenState();
}

class _VendorProfileScreenState extends State<VendorProfileScreen>
    with VendorProfileData {
  @override
  void initState() {
    // TODO: implement initState
    getVendorData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        ctx: context,
      ),
      body: Screen(
        loadingCubit: BlocProvider.of<UserCubit>(context).loading,
        child: BlocBuilder<UserCubit, UserState>(builder: (context, state) {
          if (state is UserLoaded) {
            return Container(
              width: double.infinity,
              height: 1.sh,
              margin: EdgeInsets.all(25),
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: TabBarCustom(tabNames: [
                isArabic ? 'بيانات المتجر' : 'Store Details',
                isArabic ? 'بيانات الحساب' : 'Profile Details',
              ], children: [
                GenericBuilder(
                    genericCubit: vendorCubit,
                    builder: (vendor) {
                      return StoreData(
                        vendorModel: vendor,
                      );
                    }),
                ProfileDetails(
                  user: state.user,
                ),
              ]),
            );
          }
          return SizedBox(
            height: 1.sh,
            width: double.infinity,
          );
        }),
      ),
    );
  }
}
