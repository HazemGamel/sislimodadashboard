import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/components/side_bar.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart'; // Make sure this import is present for Responsive extension
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';

@RoutePage()
class DashBoardLayout extends StatefulWidget {
  const DashBoardLayout({super.key});

  @override
  State<DashBoardLayout> createState() => _DashBoardLayoutState();
}

class _DashBoardLayoutState extends State<DashBoardLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: context.isMobile
          ? SizedBox(width: .7.sw, child: const SideBar())
          : null, // Set to null when not mobile to prevent an empty SizedBox
      appBar: context.isMobile
          ? AppBar(
              title: Text(
                '${LocaleKeys.hello.tr()} , ',
                style: AppFonts.apptextStyle.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.spMin,
                ),
              ),
            )
          : AppBar(
              toolbarHeight: 0,
            ),
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,
        child: Row(
          children: [
            if (context.isDesktop || context.isTablet)
              const SizedBox(width: 300, child: SideBar()),
            const Expanded(child: AutoRouter())
          ],
        ),
      ),
    );
  }
}
