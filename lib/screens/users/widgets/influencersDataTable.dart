import 'package:data_table_2/data_table_2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:multi_dropdown/multiselect_dropdown.dart';
import 'package:sislimoda_admin_dashboard/components/custom_multiselect.dart';
import 'package:sislimoda_admin_dashboard/models/general/option_set_model.dart';
import 'package:sislimoda_admin_dashboard/models/user/influencer_model.dart';
import 'package:sislimoda_admin_dashboard/services/app_services.dart';
import 'package:sislimoda_admin_dashboard/translations/locale_keys.g.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';
import 'package:sislimoda_admin_dashboard/utility/app_fonts.dart';
import 'package:sislimoda_admin_dashboard/utility/app_setting.dart';
import 'package:sislimoda_admin_dashboard/utility/image_path.dart';

class InfluencersDatatable extends StatefulWidget {
  const InfluencersDatatable(
      {super.key,
      required this.influencers,
      required this.updateUser,
      required this.deleteUser,
      required this.optionSet,
      required this.changeUserStatus});
  final List<InfluencerModel> influencers;
  final List<ValueItem> optionSet;
  final Function(InfluencerModel) updateUser;
  final Function(String) deleteUser;
  final Function changeUserStatus;
  @override
  State<InfluencersDatatable> createState() => _InfluencersDatatableState();
}

class _InfluencersDatatableState extends State<InfluencersDatatable> {
  @override
  Widget build(BuildContext context) {
    return DataTable2(
      dividerThickness: 0,
      columns: [
        DataColumn2(
          label: Text(
            LocaleKeys.id.tr(),
            style: AppFonts.apptextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryFontColor),
          ),
          size: ColumnSize.S,
        ),
        DataColumn2(
          label: Text(
            LocaleKeys.clientName.tr(),
            style: AppFonts.apptextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryFontColor),
          ),
          size: ColumnSize.L,
        ),
        DataColumn2(
          label: Text(
            LocaleKeys.mobileNumber.tr(),
            style: AppFonts.apptextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryFontColor),
          ),
          size: ColumnSize.M,
        ),
        DataColumn2(
          label: Text(
            LocaleKeys.email.tr(),
            style: AppFonts.apptextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryFontColor),
          ),
          size: ColumnSize.L,
        ),
        DataColumn2(
          label: Text(
            LocaleKeys.status.tr(),
            style: AppFonts.apptextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryFontColor),
          ),
          size: ColumnSize.L,
        ),
        DataColumn2(
          label: Text(
            '',
            style: AppFonts.apptextStyle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.secondaryFontColor),
          ),
          size: ColumnSize.S,
        ),
      ],
      rows: widget.influencers
          .map((element) => DataRow2(cells: [
                DataCell(Text(
                  '#${widget.influencers.indexOf(element) + 1}',
                  style: AppFonts.apptextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryFontColor),
                )),
                DataCell(Text(
                  element.name ?? 'غير مكتمل',
                  style: AppFonts.apptextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryFontColor),
                )),
                DataCell(Text(
                  element.user?.phoneNumer ?? 'غير مكتمل',
                  style: AppFonts.apptextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryFontColor),
                )),
                DataCell(Text(
                  element.user?.email ?? '',
                  style: AppFonts.apptextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.secondaryFontColor),
                )),
                DataCell(Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    true
                        ? SizedBox(
                            height: 40,
                            child: CustomMultiSelect(
                                forGroundColor: Colors.white,
                                backgroundColor: Color(int.tryParse(
                                        '0xff${element.influencerStatus?.color?.substring(1)}') ??
                                    0xffffffff),
                                isSingle: true,
                                hint: '',
                                selectedItems: [
                                  ValueItem(
                                      label: isArabic
                                          ? element.influencerStatus?.nameAr ??
                                              ''
                                          : element.influencerStatus?.nameEn ??
                                              '',
                                      value: element.influencerStatus?.id)
                                ],
                                items: widget.optionSet,
                                onChange: (List<ValueItem> value) async {
                                  if (value.isNotEmpty) {
                                    await AppService.callService(
                                        actionType: ActionType.post,
                                        apiName: 'api/Influencer/Update',
                                        body: {
                                          "id": element.id,
                                          "name": element.name,
                                          "isActive": true,
                                          "photoId": element.photoId,
                                          "userId": element.userId,
                                          "influencerStatusId":
                                              value.first.value
                                        });
                                    widget.changeUserStatus();
                                  }
                                }),
                          )
                        : Center(
                            child: Text(
                              isArabic
                                  ? (element.influencerStatus?.nameAr ?? '')
                                  : (element.influencerStatus?.nameEn ?? ''),
                              style: AppFonts.apptextStyle.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.spMin),
                            ),
                          )
                  ],
                )),
                DataCell(PopupMenuButton(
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
                              // update();
                              widget.updateUser(element);
                            },
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  AppImages.update,
                                  width: 20,
                                  height: 20,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  LocaleKeys.edit.tr(),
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
                              // delete();
                              widget.deleteUser(element.id ?? '');
                            },
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  AppImages.delete,
                                  width: 20,
                                  height: 20,
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  LocaleKeys.delete.tr(),
                                  style: AppFonts.apptextStyle.copyWith(
                                      color: AppColors.error,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400),
                                ),
                              ],
                            )),
                      ];
                    },
                    child: Icon(Icons.more_horiz))),
              ]))
          .toList(),
      // rows: products
      //     .map(
      //       (e) => DataRow2(
      //     cells: [
      //       DataCell(Text(
      //         e.slug ?? '',
      //         style: AppFonts
      //             .apptextStyle
      //             .copyWith(
      //             fontSize: 16,
      //             fontWeight:
      //             FontWeight
      //                 .w400,
      //             color: AppColors
      //                 .secondaryFontColor),
      //       )),
      //       DataCell(Text(
      //         isArabic
      //             ? (e.name?.AR ??
      //             '')
      //             : (e.name?.EN ??
      //             ''),
      //         style: AppFonts
      //             .apptextStyle
      //             .copyWith(
      //             fontSize: 16,
      //             fontWeight:
      //             FontWeight
      //                 .w400,
      //             color: AppColors
      //                 .secondaryFontColor),
      //       )),
      //       DataCell(Text(
      //         e.V ?? '',
      //         style: AppFonts
      //             .apptextStyle
      //             .copyWith(
      //             fontSize: 16,
      //             fontWeight:
      //             FontWeight
      //                 .w400,
      //             color: AppColors
      //                 .secondaryFontColor),
      //       )),
      //       DataCell(Text(
      //         e.mainPrice ?? '',
      //         style: AppFonts
      //             .apptextStyle
      //             .copyWith(
      //             fontSize: 16,
      //             fontWeight:
      //             FontWeight
      //                 .w400,
      //             color: AppColors
      //                 .secondaryFontColor),
      //       )),
      //       DataCell(Text(
      //         e.soldQuantity ?? '',
      //         style: AppFonts
      //             .apptextStyle
      //             .copyWith(
      //             fontSize: 16,
      //             fontWeight:
      //             FontWeight
      //                 .w400,
      //             color: AppColors
      //                 .secondaryFontColor),
      //       )),
      //       DataCell(
      //         Column(
      //           mainAxisAlignment:
      //           MainAxisAlignment
      //               .center,
      //           children: [
      //             InkWell(
      //               onTap: () {},
      //               child:
      //               Container(
      //                 padding: const EdgeInsets
      //                     .symmetric(
      //                     horizontal:
      //                     21,
      //                     vertical:
      //                     8),
      //                 decoration:
      //                 BoxDecoration(
      //                   borderRadius:
      //                   BorderRadius
      //                       .circular(8),
      //                   border: Border.all(
      //                       color: AppColors
      //                           .mainColor),
      //                 ),
      //                 child: Center(
      //                   child: Text(
      //                     LocaleKeys
      //                         .productsDetails
      //                         .tr(),
      //                     style: AppFonts.apptextStyle.copyWith(
      //                         fontSize:
      //                         14,
      //                         fontWeight: FontWeight
      //                             .w700,
      //                         color:
      //                         AppColors.mainColor),
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //     ],
      //   ),
      // )
      //     .toList(),
    );
  }
}
