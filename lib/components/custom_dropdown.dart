import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sislimoda_admin_dashboard/models/general/item.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sislimoda_admin_dashboard/helper/arabic_to_english_number.dart'; // Import for Responsive extension

class CustomDropdownNew extends StatefulWidget {
  const CustomDropdownNew(
      {super.key,
      required this.items,
      required this.onSelect,
      required this.title,
      this.selected});
  final List<Item> items;
  final Function(Item) onSelect;
  final String title;
  final Item? selected;
  @override
  State<CustomDropdownNew> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdownNew> {
  Item? selectedValue = Item(key: '', value: '');

  @override
  void initState() {
    // TODO: implement initState
    if (widget.selected != null &&
        widget.selected?.value != null &&
        widget.selected?.key != null) {
      selectedValue = widget.selected ?? Item(key: '', value: '');
    } else {
      selectedValue?.value = widget.title;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Item>(
        // Specify generic type for PopupMenuButton
        constraints: BoxConstraints(
            maxHeight: 300.h,
            maxWidth: context.isDesktop
                ? 300.w
                : (Responsive(context).isTablet
                    ? 250.w
                    : 200.w)), // Responsive maxWidth
        position: PopupMenuPosition.under,
        itemBuilder: (context) {
          return widget.items
              .map(
                (e) => PopupMenuItem<Item>(
                    // Specify generic type for PopupMenuItem
                    value: e, // Add value parameter
                    height: 35.h,
                    onTap: () {
                      widget.onSelect(e);
                      selectedValue = e;
                      // setState(() {}); // No need to call setState here, onTap will trigger parent rebuild
                    },
                    child: Text(
                      e.value.capitalize ?? '',
                      style: AppFonts.apptextStyle.copyWith(
                          color: Colors.black,
                          fontSize: 14.spMin,
                          fontWeight: FontWeight.w500),
                    )),
              )
              .toList();
        },
        onSelected: (item) {
          // Handle item selection here if needed, or rely on individual PopupMenuItem onTap
        },
        child: Container(
          height: 40.h,
          decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8.r)),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Text(
                selectedValue?.value.toString().capitalize ?? '',
                style: AppFonts.apptextStyle
                    .copyWith(color: Colors.grey, fontSize: 14.spMin),
              ),
              SizedBox(
                width: 10.w,
              ),
              const Icon(Icons.expand_more)
            ],
          ),
        ));
  }
}
