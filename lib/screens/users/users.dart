import 'package:auto_route/annotations.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sislimoda_admin_dashboard/components/app_bar.dart';
import 'package:sislimoda_admin_dashboard/components/button/button.dart';
import 'package:sislimoda_admin_dashboard/components/generic_bind.dart';
import 'package:sislimoda_admin_dashboard/components/screen.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/models/user/get_users_model.dart';
import 'package:sislimoda_admin_dashboard/screens/users/users_data.dart';
import 'package:sislimoda_admin_dashboard/screens/users/widgets/dahsboard_users_datatable.dart';
import 'package:sislimoda_admin_dashboard/screens/users/widgets/influencersDataTable.dart';
import 'package:sislimoda_admin_dashboard/screens/users/widgets/mobile_users.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';
import 'package:sislimoda_admin_dashboard/utility/image_path.dart';

@RoutePage()
class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> with UsersData {
  @override
  void initState() {
    // TODO: implement initState
    getUsers();
    getInfluencers();
    getMobileUsers();
    getVendorStatus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Screen(
      loadingCubit: loading,
      child: Scaffold(
          appBar: AppBarCustom(ctx: context),
          body: context.isMobile
              ? SizedBox()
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
                                LocaleKeys.userManagement.tr(),
                                style: AppFonts.apptextStyle.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 22),
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                              Text(
                                LocaleKeys.usersManagementHint.tr(),
                                style: AppFonts.apptextStyle.copyWith(
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16),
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
                          PopupMenuButton(
                            position: PopupMenuPosition.under,
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.r)),
                            constraints: BoxConstraints(minWidth: 110.w),
                            itemBuilder: (context) {
                              return [
                                PopupMenuItem(
                                    height: 35,
                                    onTap: () {
                                      addDashboardUser();
                                      // update();
                                    },
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppImages.users,
                                          width: 20,
                                          height: 20,
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          isArabic
                                              ? 'مستخدم لوحه التحكم'
                                              : 'Dashboard user',
                                          style: AppFonts.apptextStyle.copyWith(
                                              color: AppColors.black,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    )),
                                PopupMenuItem(
                                    height: 35,
                                    onTap: () {
                                      addInfluencer();
                                    },
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppImages.users,
                                          width: 20,
                                          height: 20,
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          isArabic ? 'مؤثر' : 'Influencer',
                                          style: AppFonts.apptextStyle.copyWith(
                                              color: AppColors.error,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    )),
                              ];
                            },
                            child: SizedBox(
                              width: 150,
                              height: 40,
                              child: AppButton(
                                // onPress: () {},
                                title: LocaleKeys.addUser.tr(),
                                titleFontColor: Colors.white,
                                titleFontSize: 15,
                                borderRadius: 8,
                                fontWeight: FontWeight.w700,
                              ),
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
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 16,
                            ),
                            Container(
                              height: .48.sh,
                              padding: EdgeInsets.only(left: 10, right: 10),
                              child: DefaultTabController(
                                  length: 3,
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
                                        indicatorSize: TabBarIndicatorSize.tab,
                                        indicator: BoxDecoration(
                                            color: const Color(0xffEBF4FF),
                                            borderRadius:
                                                BorderRadius.circular(6)),
                                        labelStyle: AppFonts.apptextStyle
                                            .copyWith(
                                                color: Color(0xff003B7E),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600),
                                        unselectedLabelStyle:
                                            AppFonts.apptextStyle.copyWith(
                                                color: Color(0xff556377),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400),
                                        tabs: [
                                          Tab(
                                            text: isArabic
                                                ? 'مستخدمين لوحه التحكم'
                                                : 'Dashboard users',
                                          ),
                                          Tab(
                                            text: isArabic
                                                ? 'المؤثرين'
                                                : 'Influencers',
                                          ),
                                          Tab(
                                            text: isArabic
                                                ? 'مستخدمين الموبايل'
                                                : 'Mobile users',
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
                                            DashboardUsersDatatable(
                                              dashboardUsersCubit:
                                                  dashboardUsersCubit,
                                              deleteUser: (id) {
                                                deleteDashboardUser(userId: id);
                                              },
                                              updateUser: (user) {
                                                updateDashboardUser(user: user);
                                              },
                                            ),
                                            GenericBuilder(
                                                genericCubit: influencersCubit,
                                                builder: (influencers) {
                                                  return InfluencersDatatable(
                                                    changeUserStatus: () {
                                                      getInfluencers();
                                                    },
                                                    optionSet: status,
                                                    updateUser: (influencer) {
                                                      updateInfluencer(
                                                          user: influencer);
                                                    },
                                                    deleteUser: (influencerId) {
                                                      deleteInfluencer(
                                                          userId: influencerId);
                                                    },
                                                    influencers: influencers,
                                                  );
                                                }),
                                            GenericBuilder(
                                                genericCubit: mobileUsersCubit,
                                                builder: (users) {
                                                  return MobileUsers(
                                                    dashboardUsersCubit:
                                                        mobileUsersCubit,
                                                    convertToInfluencer:
                                                        (user) {
                                                      convertUserToInfluencer(
                                                          userId:
                                                              user.id ?? '');
                                                    },
                                                  );
                                                }),
                                          ],
                                        ),
                                      )
                                    ],
                                  )),
                            ),
                          ],
                        ),
                      ))
                    ],
                  ),
                )),
    );
  }
}
