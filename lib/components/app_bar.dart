import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sislimoda_admin_dashboard/components/add_notification.dart';
import 'package:sislimoda_admin_dashboard/components/chat_item.dart';
import 'package:sislimoda_admin_dashboard/components/custom_network_image.dart';
import 'package:sislimoda_admin_dashboard/cubits/chat_cubit/chat_cubit.dart';
import 'package:sislimoda_admin_dashboard/cubits/notifications_cubit/notofocations_cubit.dart'; // Re-adding this import
import 'package:sislimoda_admin_dashboard/cubits/user_cubit/user_cubit.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart';
import 'package:sislimoda_admin_dashboard/helper/language.dart';
import 'package:sislimoda_admin_dashboard/main.dart';
import 'package:sislimoda_admin_dashboard/models/notofications/notifications_request_model.dart';
import 'package:sislimoda_admin_dashboard/screens/categories/widgets/add_category.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';
import 'package:sislimoda_admin_dashboard/utility/image_path.dart';

class AppBarCustom extends PreferredSize {
  AppBarCustom({super.key, required this.ctx, this.search})
      : super(child: Container(), preferredSize: const Size.fromHeight(120));
  final BuildContext ctx;
  final Function(String)? search;

  @override
  Widget build(BuildContext context) {
    return context.isMobile ? mobileDesign(context) : webDesign(context);
  }

  Widget webDesign(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      width: double.infinity,
      height: 60,
      child: Row(
        children: [
          SizedBox(
            width: 34.w,
          ),
          BlocBuilder<UserCubit, UserState>(
            builder: (context, state) {
              return Text(
                '${LocaleKeys.hello.tr()} , ${state is UserLoaded ? state.user.firstName : ''}',
                style: AppFonts.apptextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 24.spMin,
                ),
              );
            },
          ),
          const Spacer(),
          if (search != null)
            SizedBox(
              width: context.isDesktop
                  ? 476.w
                  : (context.isTablet ? 300.w : 200.w),
              height: 48.h,
              child: SearchBar(
                onChanged: search ?? (text) {},
                hintText: '${LocaleKeys.search.tr()}...',
                hintStyle: WidgetStateProperty.all(AppFonts.apptextStyle
                    .copyWith(
                        color: AppColors.secondaryFontColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 20.sp)),
                textStyle: WidgetStateProperty.all(AppFonts.apptextStyle
                    .copyWith(
                        color: AppColors.secondaryFontColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp)),
                leading: Row(
                  children: [
                    SizedBox(
                      width: 16.w,
                    ),
                    SvgPicture.asset(AppImages.search),
                  ],
                ),
                elevation: WidgetStateProperty.all(0),
                shape: WidgetStateProperty.all(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8))),
              ),
            ),
          SizedBox(
            width: 16.w,
          ),
          InkWell(
            onTap: () {
              Lang.changeLang().then((value) async {
                ctx.setLocale(value);
                currentSideBarContext.setLocale(value);
              });
            },
            child: Container(
              padding: EdgeInsets.all(15.w),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(250.r),
                  color: Colors.white),
              child: SvgPicture.asset(
                AppImages.lang,
                color: AppColors.secondaryFontColor,
                width: 24.w,
                height: 24.h,
              ),
            ),
          ),
          SizedBox(
            width: 16.w,
          ),
          BlocBuilder<NotofocationsCubit, NotofocationsState>(
            builder: (context, state) {
              return PopupMenuButton(
                position: PopupMenuPosition.under,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r)),
                constraints: BoxConstraints(
                    minWidth: context.isDesktop
                        ? 400.w
                        : context.isTablet
                            ? 300.w
                            : 250.w,
                    maxHeight: .4.sh),
                itemBuilder: (ctx) {
                  List<PopupMenuEntry> notifications = [
                    PopupMenuItem(
                      onTap: null,
                      enabled: false,
                      child: Row(
                        children: [
                          const Spacer(),
                          IconButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AddNotification(
                                        operationType: OperationType.add,
                                        notification: NotificationModel(),
                                      );
                                    });
                              },
                              icon: const Icon(Icons.add))
                        ],
                      ),
                    )
                  ];

                  if (state is NotofocationsLoaded) {
                    for (var element in state.notifications) {
                      notifications.add(PopupMenuItem(
                          onTap: null,
                          child: NotificationItem(
                            notification: element,
                          )));
                    }
                  }
                  return notifications;
                },
                child: Badge(
                  label: Text(state is NotofocationsLoaded
                      ? '${state.unReadcount}'
                      : '0'),
                  padding: const EdgeInsets.all(7),
                  largeSize: 25,
                  smallSize: 25,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(250.r),
                        color: Colors.white),
                    child: SvgPicture.asset(
                      AppImages.notifications,
                      width: 24,
                      height: 24,
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(
            width: 16.w,
          ),
          if (BlocProvider.of<UserCubit>(currentContext).user?.isAdmin ?? false)
            BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                return PopupMenuButton(
                  position: PopupMenuPosition.under,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r)),
                  constraints: BoxConstraints(
                      minWidth: context.isDesktop
                          ? 400.w
                          : context.isTablet
                              ? 300.w
                              : 250.w,
                      maxHeight: .4.sh),
                  itemBuilder: (ctx) {
                    List<PopupMenuEntry> chats = [
                      PopupMenuItem(
                        onTap: null,
                        enabled: false,
                        child: Row(
                          children: [
                            const Spacer(),
                            IconButton(
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AddNotification(
                                          operationType: OperationType.add,
                                          notification: NotificationModel(),
                                        );
                                      });
                                },
                                icon: const Icon(Icons.add))
                          ],
                        ),
                      )
                    ];

                    if (state is ChatLoaded) {
                      for (var element in state.chats) {
                        chats.add(PopupMenuItem(
                            onTap: null,
                            child: ChatItem(
                              chat: element,
                            )));
                      }
                    }
                    return chats;
                  },
                  child: Badge(
                    label: Text(
                        state is ChatLoaded ? '${state.unreadMessages}' : '0'),
                    padding: const EdgeInsets.all(7),
                    largeSize: 25,
                    smallSize: 25,
                    child: Container(
                      padding: EdgeInsets.all(15.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(250.r),
                          color: Colors.white),
                      child: SvgPicture.asset(
                        AppImages.chat,
                        width: 24.w,
                        height: 24.h,
                      ),
                    ),
                  ),
                );
              },
            ),
          SizedBox(
            width: 30.w,
          )
        ],
      ),
    );
  }

  Widget mobileDesign(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: true, // Will show the drawer icon
      title: Text(
        '${LocaleKeys.hello.tr()} , ',
        style: AppFonts.apptextStyle.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 14.spMin,
        ),
      ),
      actions: [
        InkWell(
          onTap: () {
            Lang.changeLang().then((value) async {
              ctx.setLocale(value);
              currentSideBarContext.setLocale(value);
            });
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(250.r),
                color: Colors.white),
            child: SvgPicture.asset(
              AppImages.lang,
              color: AppColors.secondaryFontColor,
              width: 20,
              height: 20,
            ),
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
      ],
    );
  }
}

class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key, required this.notification});

  final NotificationModel? notification;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, top: 10),
      child: Row(
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: CustomNetworkImage(
                link: notification?.photo?.fullLink ?? '',
                height: 60,
                width: 60),
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 300,
                    child: Text(
                      isArabic
                          ? notification?.title ?? ''
                          : notification?.titleEn ?? '',
                      style: AppFonts.apptextStyle.copyWith(
                          color: Colors.black, fontWeight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    getSinceTime(),
                    style: AppFonts.apptextStyle.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                width: 400,
                child: Text(
                  isArabic
                      ? notification?.description ?? ''
                      : notification?.descriptionEn ?? '',
                  maxLines: 1,
                  style: AppFonts.apptextStyle.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: 13),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  String getSinceTime() {
    DateTime date =
        DateFormat('dd-MM-yyy HH:mm:ss').parse(notification?.created ?? '');
    DateTime serverTime = DateTime.now();
    String sinceTime = '';
    int min = serverTime.difference(date).inMinutes;
    if (min < 1) {
      sinceTime = isArabic ? 'الان' : 'just now';
    } else if (min >= 1 && min < 60) {
      sinceTime = isArabic ? 'منذ $min دقائق' : 'since $min miniutes';
    } else {
      int hours = serverTime.difference(date).inHours;
      if (hours >= 1 && hours < 24) {
        sinceTime = isArabic
            ? 'منذ $hours ساعات و ${min % 60} دقايق '
            : 'since $hours hours and ${min % 60} miniutes';
      } else {
        // sinceTime = DateFormat.Hms().format(date);
        sinceTime =
            DateFormat('MMMMEEEEd', isArabic ? 'ar' : 'en').format(date);
        sinceTime =
            '$sinceTime  ${isArabic ? "ساعه" : "hour"} ${DateFormat('jm', isArabic ? 'ar' : 'en').format(date)} ';
      }
    }
    return sinceTime;
  }
}
